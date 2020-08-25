From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/misc: add option unprivilegedUsernsClone
Date: Tue, 25 Aug 2020 08:08:14 +0000
Message-ID: <96080.rc476258892@nixpkgs.nixlore.dev>
In-Reply-To: <96080.patch.e21e5a948393@nixpkgs.nixlore.dev>
References: <96080@nixpkgs.nixlore.dev> <96080.patch.e21e5a948393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96080#discussion_r476258892
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/hardened.nix b/nixos/modules/profiles/hardened.nix
> @@ -27,6 +27,9 @@ with lib;
>  
>    security.forcePageTableIsolation = mkDefault true;
>  
> +  # This is required by podman to run containers in rootless mode.
> +  security.unprivilegedUsernsClone = mkDefault (if config.virtualisation.containers.enable then true else false);

Not a blocker but to me it is easier to read without the `if`, as in `mkDefault config.virtualisation.containers.enable`.
