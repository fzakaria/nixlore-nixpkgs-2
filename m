From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pcscd's nixos module by default returns policykit auth errors
Date: Thu, 29 Apr 2021 06:11:42 +0000
Message-ID: <121121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121121
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

On nixos-unstable, pcscd does not work out of the box.

Configuring `services.pcscd.enable = true` isn't sufficient for a regular user to use pcscd because it has policykit enabled by default, but no policy is included to permit a user to talk to it.

**To Reproduce**
Steps to reproduce the behavior:

1. configure `services.pcscd.enable = true;`
2. Insert a yubikey, try to interact with pcscd (i.e. with `gpg2 --card-status`)
3. Observe the following logs in `sudo journalctl -u pcscd -o cat`
    ```
    00000000 auth.c:119:IsClientAuthorized() Error in authorization: GDBus.Error:org.freedesktop.PolicyKit1.Error.Failed: Action org.debian.pcsc-lite.access_pcsc is not registered
    00000032 auth.c:137:IsClientAuthorized() Process 2625 (user: 1000) is NOT authorized for action: access_pcsc
    ```

**Expected behavior**

Enabling pcscd, and perhaps adding your user to a group, should be sufficient to talk to it.

I was able to work around the issue by adding the following to my configuration:

```
  environment.systemPackages = [ pkgs.pcsclite ];

  security.polkit.extraConfig = ''
      polkit.addRule(function(action, subject) {
        if (action.id == "org.debian.pcsc-lite.access_pcsc" &&
          subject.isInGroup("wheel")) {
          return polkit.Result.YES;
        }
      });
  '';
```

I think the pcscd module should similarly add a policykit rule that allows a specific group to access pcscd.

**Notify maintainers**

cc @peterhoeg 


-------------------------------------

It seems pretty straightforward to fix this. I think the main question is just whether we add a new group for it (yes I think) and what we name it (smartcard? pcsc? something else?)

There's also both `org.debian.pcsc-lite.access_pcsc` and `org.debian.pcsc-lite.access_card` defined in `${pkgs.pcsclite}/share/polkit-1/actions/org.debian.pcsc-lite.policy`, but for my use I only seem to need `access_pcsc`.

It's not clear to me if we want to setup polkit rules for both of those or not.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121121
