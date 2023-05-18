From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reindeer: init at unstable-2023-05-18
Date: Thu, 18 May 2023 20:26:53 +0000
Message-ID: <232699.rc1198272254@nixpkgs.nixlore.dev>
In-Reply-To: <232699.rc1198246907@nixpkgs.nixlore.dev>
References: <232699@nixpkgs.nixlore.dev> <232699.rc1198246907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232699#discussion_r1198272254
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/reindeer/default.nix b/pkgs/development/tools/reindeer/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    {
> +      description = "Reindeer is a tool which takes Rust Cargo dependencies and generates Buck build rules";
> +      homepage = "https://github.com/facebookincubator/reindeer";
> +      license = with licenses; [ mit ];
> +      maintainers = with maintainers; [ nickgerace ];
> +    };
> +
> +  passthru.updateScript = nix-update-script { };

for some background since there's no docs for it yet, nix-update-script is defined [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/common-updater/nix-update.nix) and uses [nix-update](https://github.com/Mic92/nix-update) under the hood. Just `nix-update-script { }` (roughly equivalent to running `nix-update reindeer`) should be sufficient here without any further configuration
