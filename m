From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fclones: add Darwin support, bump 0.14.0 -> 0.15.0
Date: Tue, 14 Sep 2021 12:04:09 +0000
Message-ID: <137626.rc708198195@nixpkgs.nixlore.dev>
In-Reply-To: <137626.rc707918856@nixpkgs.nixlore.dev>
References: <137626@nixpkgs.nixlore.dev> <137626.rc707918856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137626#discussion_r708198195
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fclones/default.nix b/pkgs/tools/misc/fclones/default.nix
> @@ -1,20 +1,27 @@
> [...]
> -  nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ udev ];
> +  buildInputs = [ ] ++ lib.optionals (stdenv.isDarwin) [
> +    AppKit
> +    libiconv
> +  ];
>  
>    # tests in dedupe.rs fail due to

Then please only disable them for darwin.
