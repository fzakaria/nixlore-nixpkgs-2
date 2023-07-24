From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/image: systemd-repart based GPT image builder
Date: Mon, 24 Jul 2023 23:07:58 +0000
Message-ID: <245250.rc1272841869@nixpkgs.nixlore.dev>
In-Reply-To: <245250.rc1272823782@nixpkgs.nixlore.dev>
References: <245250@nixpkgs.nixlore.dev> <245250.rc1272823782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245250#discussion_r1272841869
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/gpt.nix b/nixos/modules/image/gpt.nix
> @@ -0,0 +1,199 @@
> [...]
> +          ] ++ fileSystemTools;
> +        } ''
> +        amendedRepartDefinitions=$(${amendRepartDefinitions} ${partitions} ${definitionsDirectory})
> +
> +        mkdir -p $out
> +        cd $out
> +
> +        fakeroot systemd-repart \

No idea what `unshare` does but I'll give it a try.
