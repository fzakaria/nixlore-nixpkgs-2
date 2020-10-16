From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brotli: 1.0.7 -> 1.0.9
Date: Fri, 16 Oct 2020 04:21:43 +0000
Message-ID: <100436.rc506043151@nixpkgs.nixlore.dev>
In-Reply-To: <100436.patch.dd72a7817e26@nixpkgs.nixlore.dev>
References: <100436@nixpkgs.nixlore.dev> <100436.patch.dd72a7817e26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100436#discussion_r506043151
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/brotli/default.nix b/pkgs/tools/compression/brotli/default.nix
> @@ -32,7 +32,14 @@ stdenv.mkDerivation rec {
> [...]
> +  prePatch = "rm BUILD"
> +    # Upstream fixed this reference to runtime-path after the release
> +    # and with this references g++ complains about invalid option -R
> +    + ''
> +
> +      sed -i 's/ -R''${libdir}//' scripts/libbrotli*.pc.in
> +      cat scripts/libbrotli*.pc.in
> +    '';

```suggestion
  prePatch = ''
      rm BUILD

      # Upstream fixed this reference to runtime-path after the release
      # and with this references g++ complains about invalid option -R
      sed -i 's/ -R''${libdir}//' scripts/libbrotli*.pc.in
      cat scripts/libbrotli*.pc.in
    '';
```
