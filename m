From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: fix libgcc_s.so.1 -> not found
Date: Tue, 18 Apr 2023 17:14:05 +0000
Message-ID: <226489.rc1170348539@nixpkgs.nixlore.dev>
In-Reply-To: <226489.rc1169441018@nixpkgs.nixlore.dev>
References: <226489@nixpkgs.nixlore.dev> <226489.rc1169441018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226489#discussion_r1170348539
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/tools.nix b/pkgs/development/mobile/androidenv/tools.nix
> @@ -6,7 +6,9 @@ deployAndroidPackage {
>    nativeBuildInputs = [ makeWrapper ]
>      ++ lib.optionals (os == "linux") [ autoPatchelfHook ];
>    buildInputs = lib.optional (os == "linux") (
> -      (with pkgs; [ glibc freetype fontconfig fontconfig.lib])
> +      (with pkgs; [ glibc freetype fontconfig fontconfig.lib
> +        stdenv.cc.cc.libgcc # fix for https://github.com/NixOS/nixpkgs/issues/226357

@github I'm in the Android app, and there's no apply button for the suggestion!

Anyway! I'll apply the suggestion as soon as possible, even though, I don't understand the reason behind the `or null` part. Would you explain more? In my view the `or null` is supposed to make it less likely to break in the future, right? But why do we want that when we can be explicit about the dependencies and have a fail-fast mindset to make reading, debugging, and fixing future problems easier?
