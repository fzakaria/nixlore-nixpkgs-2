From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] flutter stable (1.12.13+hotfix.9 -> 1.17.3), beta (1.15.17 -> 1.19.0-4.1.pre) and dev (1.17.0-dev.5.0 -> 1.20.0-0.0.pre) update
Date: Wed, 17 Jun 2020 16:32:56 +0000
Message-ID: <90681.rc441676289@nixpkgs.nixlore.dev>
In-Reply-To: <90681.patch.f1e1588fa48c@nixpkgs.nixlore.dev>
References: <90681@nixpkgs.nixlore.dev> <90681.patch.f1e1588fa48c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90681#discussion_r441676289
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix
> @@ -6,26 +6,28 @@ let
> [...]
> -  stable = mkFlutter {
> +  stable = mkFlutter rec {
>      pname = "flutter";
>      channel = "stable";
> -    version = "1.12.13+hotfix.9";
> -    sha256Hash = "1ql3zvmmk5zk47y30lajxaam04q6vr373dayq15jv4vpc0fzif1y";
> +    version = "1.17.3";
> +    filename = "flutter_linux_${version}-${channel}.tar.xz";

It seems like flutter changed the naming scheme everywhere, this should probably be changed in `flutter.nix` to prevent boilerplate code.
