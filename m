From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDartApplication: init
Date: Wed, 10 May 2023 02:49:15 +0000
Message-ID: <229770.rc1189303617@nixpkgs.nixlore.dev>
In-Reply-To: <229770.rc1185576402@nixpkgs.nixlore.dev>
References: <229770@nixpkgs.nixlore.dev> <229770.rc1185576402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229770#discussion_r1189303617
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/dart-sass/default.nix b/pkgs/development/tools/misc/dart-sass/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "sass";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-U6enz8yJcc4Wf8m54eYIAnVg/jsGi247Wy8lp1r1wg4=";
> +  };
> +
> +  pubspecLockFile = ./pubspec.lock;

Looks like upstream does not want to include it because dart-sass is also a library and must not impose specific version requirements, makes sense: https://github.com/sass/dart-sass/pull/1948#issuecomment-1539185332
