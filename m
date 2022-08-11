From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_texlab:_4.2.0_=E2=86=92_4.2.1?=
Date: Thu, 11 Aug 2022 11:13:00 +0000
Message-ID: <186010.rc943364860@nixpkgs.nixlore.dev>
In-Reply-To: <186010.rc943146147@nixpkgs.nixlore.dev>
References: <186010@nixpkgs.nixlore.dev> <186010.rc943146147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186010#discussion_r943364860
X-GitHub-Login: kira-bruneau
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

Oh thanks that's a good point! I had to do something like this for another package, so I forgot to add a comment here :sweat_smile:
