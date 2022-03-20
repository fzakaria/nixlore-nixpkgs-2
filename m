From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Sun, 20 Mar 2022 17:53:17 +0000
Message-ID: <164943.rc830651335@nixpkgs.nixlore.dev>
In-Reply-To: <164943.patch.52c98fc3e9b5@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev> <164943.patch.52c98fc3e9b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943#discussion_r830651335
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -197,5 +197,6 @@ rec {
>    systemdUtils = {
>      lib = import ./systemd-lib.nix { inherit lib config pkgs; };
>      unitOptions = import ./systemd-unit-options.nix { inherit lib systemdUtils; };
> +    types = import ./systemd-types.nix { inherit lib systemdUtils; };

```suggestion
    lib = import ./systemd/lib.nix { inherit lib config pkgs; };
    unitOptions = import ./systemd/unit-options.nix { inherit lib systemdUtils; };
    types = import ./systemd/types.nix { inherit lib systemdUtils; };
```
Maybe? I am not sure. Just an idea.
