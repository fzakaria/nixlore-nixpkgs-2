From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS manual section on Cleaning the Nix Store is missing useful info
Date: Wed, 10 Jun 2020 00:14:38 +0000
Message-ID: <89998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89998
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The NixOS manual [Chapter 40. Cleaning the Nix Store](https://nixos.org/nixos/manual/index.html#sec-nix-gc) mentions the `nix.gc` options for configuring automatic garbage collection. It explicitly calls out that this only collects garbage and that it doesn't remove old system configurations, that you have to run `nix-collect-garbage -d` for that.

The issue I'm having is that, according to the code, there exists an option `nix.gc.options` that can be used to pass arbitrary options to `nix-collect-garbage`. It seems like this would be a great way to set up automatic collection of old profiles (which can be important given `system.autoUpgrade.enable` will create a new system generation every night). But it's not listed in the manual.

It would be really helpful if the manual could demonstrate the options necessary to clean up old generations. I expect that will look like

```nix
{
  nix.gc.automatic = true;
  nix.gc.options = "--delete-older-than 30d";
}
```

This will of course clean up all profiles, not just the system profile, so that would also have to be documented. Long term it would be nice to have a way to clean up just the system profile, but that requires a separate `nix-env` invocation as `nix-collect-garbage` doesn't take specific profiles. This could be done by defining new options under `nix.gc` to control this and translate into calls to `nix-env` prior to `nix-collect-garbage`. I realize I could define my own service but I shouldn't have to be familiar with defining custom services for this.

**Notify maintainers**
@edolstra 

**Metadata**
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.5.0, macOS 10.15.5`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.5`
 - channels(lily): `"nixpkgs-20.09pre227348.4454219156a"`
 - nixpkgs: `/Users/lily/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89998
