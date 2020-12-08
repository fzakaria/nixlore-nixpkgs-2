From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nscd: start in early boot
Date: Tue, 08 Dec 2020 09:05:11 +0000
Message-ID: <106336.rc538158152@nixpkgs.nixlore.dev>
In-Reply-To: <106336.patch.18b07c43043f@nixpkgs.nixlore.dev>
References: <106336@nixpkgs.nixlore.dev> <106336.patch.18b07c43043f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106336#discussion_r538158152
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nscd.nix b/nixos/modules/services/system/nscd.nix
> @@ -66,20 +70,19 @@ in
> [...]
> +          Restart = "always";
> +          ExecReload = [
> +            "${nscd}/sbin/nscd --invalidate passwd"
> +            "${nscd}/sbin/nscd --invalidate group"
> +            "${nscd}/sbin/nscd --invalidate hosts"
> +          ];
> +        };
>        };

I first added `Before` here after I realized it needs to be outside of serviceConfig.
