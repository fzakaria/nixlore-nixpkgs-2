From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] candle: write user settings to ~/.config/candle, not ${candle}/bin
Date: Tue, 31 Aug 2021 12:21:19 +0000
Message-ID: <134605.rc699267834@nixpkgs.nixlore.dev>
In-Reply-To: <134605.patch.ba16639fa7e4@nixpkgs.nixlore.dev>
References: <134605@nixpkgs.nixlore.dev> <134605.patch.ba16639fa7e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134605#discussion_r699267834
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/candle/default.nix b/pkgs/applications/misc/candle/default.nix
> @@ -5,12 +5,14 @@ mkDerivation rec {
> [...]
> -    rev    = "v${version}";
> +    owner = "Denvi";
> +    repo = "Candle";
> +    rev = "v${version}";
>      sha256 = "1gpx08gdz8awbsj6lsczwgffp19z3q0r2fvm72a73qd9az29pmm0";
>    };
>  
> +  patches = [ ./candle-settings.diff ];

Please include comment on why we have this patch. Mention that upstream has gone quiet, etc...
