From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-go: fix executable name
Date: Sat, 23 May 2020 12:26:11 +0000
Message-ID: <88610.rc429541717@nixpkgs.nixlore.dev>
In-Reply-To: <88610.rc429522737@nixpkgs.nixlore.dev>
References: <88610@nixpkgs.nixlore.dev> <88610.rc429522737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88610#discussion_r429541717
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wireguard-go/default.nix b/pkgs/tools/networking/wireguard-go/default.nix
> @@ -17,6 +17,10 @@ buildGoPackage rec {
>  
>    passthru.updateScript = ./update.sh;
>  
> +  postInstall = ''
> +    ln -sf $out/bin/wireguard $out/bin/wireguard-go

We shouldn't silently add a compatibility wrapper without notifying users to ever migrate, because then we can't remove the wrapper.

In the case of neomutt, we had a compatibility wrapper nagging users to switch (removed in https://github.com/NixOS/nixpkgs/pull/63687).

In the case of `wireguard-go`, I'd be more in favour of not providing the backwards compat wrapper at all.
