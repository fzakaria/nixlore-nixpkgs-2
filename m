From: "romatthe" <romatthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Shells installed via Nix are not included in `/etc/shells`
Date: Wed, 23 Jun 2021 15:02:40 +0000
Message-ID: <127924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127924
X-GitHub-Login: romatthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Shells installed via Nix are not included in `/etc/shells`.

**To Reproduce**
A basic Nix-managed user with a shell set like this will do it:
```nix
users.users.romatthe = {
    description = "Robin Mattheussen";
    isNormalUser = true;
    shell = pkgs.fish;
    extraGroups = [ "wheel" "networkmanager" ];
};
```
The fish shell will not be included in `/etc/shells`:

```bash
cat /etc/shells
   1   /run/current-system/sw/bin/bash
   2   /run/current-system/sw/bin/sh
   3   /bin/sh
```

**Additional context**
While this seems like a fairly trivial issue, and it easy to solve, it causes some seemingly unrelated problems.

I recently installed a fresh copy of NixOS 21.05 on my desktop, and decided to install the recently released GNOME 40 to give it a test drive. However, on the GDM log-in screen, my user did not appear and I had to type it in manually, despite the fact that I had clearly set `isNormalUser = true;` for my Nix-managed user. After digging into this for several weeks, I discovered that GDM retrieves a list of users over DBUS from [`AccountService`](https://www.freedesktop.org/wiki/Software/AccountsService/). Now, AccountService, in its turn, [determines whether or not to list your user based on whether it has set a 'valid' shell](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/blob/ceb0300c6249d284a27280874a0c20466c664a45/src/user-classify.c#L93), and the list of valid shells come from `/etc/shells`.

This means that because the installed shell was not included in `/etc/shells`, my user would never be listed in the GDM login screen.

Now, there is a very easy way to solve this, simply by doing:

```nix
  # We need to add our chosen shell to /etc/shells, otherwise AccountService
  # will think we're a system user and not list us on the login screen
  environment.shells = [ pkgs.fish ];
```

However, since it took me weeks to figure this out, it will most likely be extremely confusing to the average new NixOS user. Therefore I think this should probably be amended so that at the very least, a newly created user shows up in GDM (which is still the default display manager for many).

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.10, NixOS, 21.05.20210617.bad3ccd (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127924
