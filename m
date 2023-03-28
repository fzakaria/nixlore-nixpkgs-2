From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typst: 23-03-21-2 -> 23-03-28
Date: Tue, 28 Mar 2023 13:18:00 +0000
Message-ID: <223541.rc1150598796@nixpkgs.nixlore.dev>
In-Reply-To: <223541.patch.c9e77048fbeb@nixpkgs.nixlore.dev>
References: <223541@nixpkgs.nixlore.dev> <223541.patch.c9e77048fbeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223541#discussion_r1150598796
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/typst/default.nix b/pkgs/tools/typesetting/typst/default.nix
> @@ -42,9 +37,8 @@ rustPlatform.buildRustPackage rec {
>      rm cli/build.rs
>    '';
>  
> -  # git revision used for `--version`
> -  # https://github.com/typst/typst/blob/b934a2fd83d63fc115c01f959e888c7bc1aa87e4/cli/build.rs#L7
> -  TYPST_HASH = "b934a2fd";
> +  # https://github.com/typst/typst/blob/056d15a/cli/src/main.rs#L164
> +  TYPST_VERSION = "056d15a";

we should be able to just use the tag since the name of the environment variable changed
```suggestion
  TYPST_VERSION = version;
```
