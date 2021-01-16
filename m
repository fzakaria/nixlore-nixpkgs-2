From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdu: 2.3.0 -> 3.0.0
Date: Sat, 16 Jan 2021 09:40:50 +0000
Message-ID: <109491.rc558832584@nixpkgs.nixlore.dev>
In-Reply-To: <109491.patch.054c9f390066@nixpkgs.nixlore.dev>
References: <109491@nixpkgs.nixlore.dev> <109491.patch.054c9f390066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109491#discussion_r558832584
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/gdu/default.nix b/pkgs/tools/system/gdu/default.nix
> @@ -6,21 +6,21 @@
> [...]
>  
> -  buildFlagsArray = [ "-ldflags=-s -w -X main.AppVersion=${version}" ];
> +  buildFlagsArray = [ "-ldflags=-s -w -X github.com/dundee/gdu/build.Version=${version}" ];
>  
> -  # analyze/dev_test.go: undefined: processMounts
> -  doCheck = !stdenv.isDarwin;
> +  # tests fail is the version is set
> +  doCheck = false;

`TestVersion` is using `development`. Looks like that the tests could pass by replacing `development` with the current version.

```suggestion
  postPatch = ''
    substituteInPlace cmd/cmd_test.go --replace "development" "${version}"
  '';
```
