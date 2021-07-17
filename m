From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 56.0.0 -> 59.0.0
Date: Sat, 17 Jul 2021 18:47:12 +0000
Message-ID: <130248.rc671730621@nixpkgs.nixlore.dev>
In-Reply-To: <130248.rc670754507@nixpkgs.nixlore.dev>
References: <130248@nixpkgs.nixlore.dev> <130248.rc670754507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130248#discussion_r671730621
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mkvtoolnix/default.nix b/pkgs/applications/video/mkvtoolnix/default.nix
> @@ -1,69 +1,138 @@
> [...]
> +    ''
> +      runHook pre${name}
>  
> -stdenv.mkDerivation rec {
> +      rake ${args}
> +
> +      runHook post${name}
> +    '';

It is ugly and abstracts things away. We can just copy the the snippet.
