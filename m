From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron_19: init at 19.0.7
Date: Thu, 07 Jul 2022 13:41:45 +0000
Message-ID: <180269.rc915889190@nixpkgs.nixlore.dev>
In-Reply-To: <180269.rc915836873@nixpkgs.nixlore.dev>
References: <180269@nixpkgs.nixlore.dev> <180269.rc915836873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180269#discussion_r915889190
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/generic.nix b/pkgs/development/tools/electron/generic.nix
> @@ -39,21 +40,23 @@ let
> [...]
> +     aarch64-darwin = "darwin-arm64";
> +  } // lib.optionalAttrs (lib.versionOlder version "19.0.0") {
> +    i686-linux = "linux-ia32";
>    };
>  
>    get = as: platform: as.${platform.system} or
> -    "Unsupported system: ${platform.system}";
> +    throw "Unsupported system: ${platform.system}";

the third time's the charm 715b769
