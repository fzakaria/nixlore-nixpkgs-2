From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: fix libgcc_s.so.1 -> not found
Date: Mon, 17 Apr 2023 12:28:58 +0000
Message-ID: <226489.rc1168611188@nixpkgs.nixlore.dev>
In-Reply-To: <226489.rc1168042265@nixpkgs.nixlore.dev>
References: <226489@nixpkgs.nixlore.dev> <226489.rc1168042265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226489#discussion_r1168611188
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

I didn't build the `diffoscope` to reproduce it. I just ran the tests. Take a look at the [README.md](https://github.com/NixOS/nixpkgs/blob/e8121fa7db800faac2e7160b1958d7125c030073/pkgs/development/mobile/androidenv/README.md) file.
