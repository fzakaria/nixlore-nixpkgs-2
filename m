From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Fri, 11 Aug 2023 23:56:11 +0000
Message-ID: <234615.rc1291896835@nixpkgs.nixlore.dev>
In-Reply-To: <234615.patch.038d78d4ce9f@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.patch.038d78d4ce9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1291896835
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dconf.nix b/nixos/modules/programs/dconf.nix
> @@ -3,12 +3,158 @@
> [...]
> +    } ''
> +    if [[ -f ${dir} ]]; then
> +      echo "Dconf keyfiles should be a directory but a file is provided: ${dir}"
> +      exit 1
> +    fi
> +
> +    dconf compile db ${dir} || (
> +      echo "The Dconf keyfiles are invalid: ${dir}"

dconf should be lowercase.
