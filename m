From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl-impersonate: init at 0.5.4 and replace curl-impersonate-bin
Date: Tue, 11 Oct 2022 19:24:56 +0000
Message-ID: <194310.rc992701340@nixpkgs.nixlore.dev>
In-Reply-To: <194310.rc990771548@nixpkgs.nixlore.dev>
References: <194310@nixpkgs.nixlore.dev> <194310.rc990771548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194310#discussion_r992701340
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl-impersonate/default.nix b/pkgs/tools/networking/curl-impersonate/default.nix
> @@ -1,27 +1,188 @@
> [...]
>    };
> +in
> +
> +symlinkJoin rec {
> +  pname = "curl-impersonate";
> +  inherit (passthru.curl-impersonate-ff) version meta;
> +
> +  name = "${pname}-${version}";

It wouldn't be adding `pname` to the environment anymore than setting `pname` on a `stdenv.mkDerivation` does, would it? It seems it gets created as an env variable with a plain `stdenv.mkDerivation` package as well (but I don't really care whether it's at the top or in passthru either way, so I'll adjust it to whatever consensus is there)
