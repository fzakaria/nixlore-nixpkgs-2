From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 56.0.0 -> 59.0.0
Date: Wed, 21 Jul 2021 11:10:18 +0000
Message-ID: <130248.rc673879257@nixpkgs.nixlore.dev>
In-Reply-To: <130248.rc670754507@nixpkgs.nixlore.dev>
References: <130248@nixpkgs.nixlore.dev> <130248.rc670754507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130248#discussion_r673879257
X-GitHub-Login: peterhoeg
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

Of course we can just copy it - it's just ugly duplication if we do. The proper way is of course to modify the generic builder (or create a new one specifically for `rake` projects) but that's out of scope here. Do you find it tangibly harder to understand or is it just a stylistic choice?
