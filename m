From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: fix libgcc_s.so.1 -> not found
Date: Mon, 17 Apr 2023 12:31:39 +0000
Message-ID: <226489.rc1168614250@nixpkgs.nixlore.dev>
In-Reply-To: <226489.rc1168042265@nixpkgs.nixlore.dev>
References: <226489@nixpkgs.nixlore.dev> <226489.rc1168042265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226489#discussion_r1168614250
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/tools.nix b/pkgs/development/mobile/androidenv/tools.nix
> @@ -6,7 +6,7 @@ deployAndroidPackage {
>    nativeBuildInputs = [ makeWrapper ]
>      ++ lib.optionals (os == "linux") [ autoPatchelfHook ];
>    buildInputs = lib.optional (os == "linux") (
> -      (with pkgs; [ glibc freetype fontconfig fontconfig.lib])
> +      (with pkgs; [ glibc freetype fontconfig fontconfig.lib stdenv.cc.cc ])

`libgcc` also works. Thanks for this hint. check out https://github.com/NixOS/nixpkgs/pull/226489/commits/0ed63be46aacdb79f19b003e25ec08a2e0ef5a61
