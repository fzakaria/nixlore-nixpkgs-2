From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_texlab:_4.2.0_=E2=86=92_4.2.1?=
Date: Thu, 11 Aug 2022 06:46:57 +0000
Message-ID: <186010.rc943146147@nixpkgs.nixlore.dev>
In-Reply-To: <186010.patch.f3c625562121@nixpkgs.nixlore.dev>
References: <186010@nixpkgs.nixlore.dev> <186010.patch.f3c625562121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186010#discussion_r943146147
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/texlab/default.nix b/pkgs/development/tools/misc/texlab/default.nix
> @@ -2,41 +2,52 @@
> [...]
> -
>      # Remove generated dylib of human_name dependency. TexLab statically
>      # links to the generated rlib and doesn't reference the dylib. I
>      # couldn't find any way to prevent building this by passing cargo flags.
>      # See https://github.com/djudd/human-name/blob/master/Cargo.toml#L43
>      rm "$out/lib/libhuman_name${stdenv.hostPlatform.extensions.sharedLibrary}"
>      rmdir "$out/lib"
> +  '' + lib.optionalString (!isCross) ''

```suggestion
  ''
  # When we cross compile we cannot run the output executable to generate
  # the man page.
  + lib.optionalString (!isCross) ''
```
