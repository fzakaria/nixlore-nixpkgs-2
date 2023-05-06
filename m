From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfy-sh: build node dependencies with nodejs_18
Date: Sat, 06 May 2023 18:34:03 +0000
Message-ID: <230188.rc1186731635@nixpkgs.nixlore.dev>
In-Reply-To: <230188.rc1186694941@nixpkgs.nixlore.dev>
References: <230188@nixpkgs.nixlore.dev> <230188.rc1186694941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230188#discussion_r1186731635
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ntfy-sh/default.nix b/pkgs/tools/misc/ntfy-sh/default.nix
> @@ -6,7 +6,9 @@ let
>    nodeDependencies = (import ./node-composition.nix {
>      inherit pkgs nodejs;
>      inherit (stdenv.hostPlatform) system;
> -  }).nodeDependencies;
> +  }).nodeDependencies.override {
> +    buildInputs = with pkgs; [ pkgconfig pixman cairo pango ];

Okay, I figured it out and you're right. I tried to do the right thing, but in doing so I misread the aliases file. It's fixed now, and I also removed the use of `pkgs`.
