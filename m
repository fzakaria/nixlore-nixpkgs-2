From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SP800-90B_EntropyAssessment: init at 1.1.6
Date: Thu, 24 Aug 2023 08:35:23 +0000
Message-ID: <246568.rc1303995310@nixpkgs.nixlore.dev>
In-Reply-To: <246568.patch.188e5aea141b@nixpkgs.nixlore.dev>
References: <246568@nixpkgs.nixlore.dev> <246568.patch.188e5aea141b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246568#discussion_r1303995310
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/SP800-90B_EntropyAssessment/default.nix b/pkgs/tools/misc/SP800-90B_EntropyAssessment/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    hash = "sha256-KZQ7kC0PbBkjLEQZIqYakQ91OvCxruhdfUwiRHtno3w=";
> +  };
> +
> +  buildInputs = [ bzip2 libdivsufsort jsoncpp openssl mpfr ];
> +
> +  sourceRoot = "source/cpp";
> +
> +  makeFlags = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [

```nix
  postPatch = ''
    substituteInPlace Makefile \
      --replace "-march=native" ""
  '';
```
https://github.com/usnistgov/SP800-90B_EntropyAssessment/blob/1d8b0af9781eec03a862fa65256d68e107eee31c/cpp/Makefile#L7

`march=native` is impure and breaks running the program on cpus older than the builder cpu


Native aarch64 build fails
https://logs.ofborg.org/?key=nixos/nixpkgs.246568&attempt_id=fa519229-9a55-4eb7-8134-e150412ee5d3

```suggestion
  makeFlags = [
```

Looked at the makefile and it should be ok to have these unconditional
