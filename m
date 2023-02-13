From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: fix autopatching toolchains
Date: Mon, 13 Feb 2023 21:41:53 +0000
Message-ID: <216142.rc1105046178@nixpkgs.nixlore.dev>
In-Reply-To: <216142.rc1105039225@nixpkgs.nixlore.dev>
References: <216142@nixpkgs.nixlore.dev> <216142.rc1105039225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216142#discussion_r1105046178
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/ndk-bundle/default.nix b/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
> @@ -7,13 +7,33 @@ let
> [...]
>    ]) + ":${platform-tools}/platform-tools";
>  in
> -deployAndroidPackage {
> +deployAndroidPackage rec {
>    inherit package os;
> -  nativeBuildInputs = [ makeWrapper ]
> -    ++ lib.optionals stdenv.isLinux [ autoPatchelfHook ];
> +  nativeBuildInputs = [ makeWrapper autoPatchelfHook ];

Ah, forgot to undo that.
