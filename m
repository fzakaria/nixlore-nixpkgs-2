From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildFlutterApplication: Wrap buildDartApplication
Date: Tue, 11 Jul 2023 12:47:40 +0000
Message-ID: <231483.rc1259685883@nixpkgs.nixlore.dev>
In-Reply-To: <231483.rc1199211120@nixpkgs.nixlore.dev>
References: <231483@nixpkgs.nixlore.dev> <231483.rc1199211120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231483#discussion_r1259685883
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dart/build-dart-application/default.nix b/pkgs/build-support/dart/build-dart-application/default.nix
> @@ -32,35 +37,80 @@
> [...]
> +        fi
> +      ''}
> 
> -  # When stripping, it seems some ELF information is lost and the dart VM cli
> -  # runs instead of the expected program. Don't strip if it's an exe output.
> -  dontStrip = args.dontStrip or (dartOutputType == "exe");
> +      ${args.preUnpack or ""}
> +    '';

The code is simpler this way and if we refactor things we might as well simplify them.
