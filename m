From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Sun, 27 Jun 2021 01:29:13 +0000
Message-ID: <104457.rc659246490@nixpkgs.nixlore.dev>
In-Reply-To: <104457.rc634924214@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev> <104457.rc634924214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#discussion_r659246490
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/public-inbox.nix b/nixos/modules/services/mail/public-inbox.nix
> @@ -0,0 +1,517 @@
> [...]
> +    # to allow traversal of directories they create in RootDirectory=.
> +    UMask = "0066";
> +    RootDirectory = "/run/public-inbox-${srv}/root";
> +    RootDirectoryStartOnly = true;
> +    WorkingDirectory = stateDir;
> +    MountAPIVFS = true;
> +    BindReadOnlyPaths = [
> +      builtins.storeDir

@Gaelan, indeed, since this module is not using `DynamicUser` nor `RootDirectoryStartOnly`, `systemd-confinement` should be doable.
Of course `ProtectSystem` will have to be disabled (it would override the `tmpfs` built by `systemd-confinement`). As a side note, `systemd-confinement` has [an assert for that](https://github.com/NixOS/nixpkgs/blob/b99a500a045e73fcabfb141b33fe0b9021966040/nixos/modules/security/systemd-confinement.nix#L163) but in terms of usability this should probably just be a `mkForce false`.

However `systemd-confinement`'s profiles are [hard to write and maintain](http://cgit.notk.org/asmadeus/nixos-config.git/tree/profiles/postgresql.nix#n14%C2%B7), so I'm not really up for that task.

Best would be to start by writing `AppArmor` profiles :
1. they can include usual rules (like `abstractions/base`, `abstractions/nameservice`, etc.);
2. `apparmorRulesFromClosure` can handle store paths as done by `systemd-confinement`;
3. the `complain` mode produce a log helping a lot to generate profiles using `aa-logprof`.

Both `systemd-confinement` and `AppArmor` can be used together, once written `systemd-confinement` is enabled by default which is not the case of `AppArmor` (which is behind `security.apparmor.enable`), but `AppArmor` profiles are easier to start with.
