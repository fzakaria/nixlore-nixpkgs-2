From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] setuptoolsDepsVersionHook: init
Date: Wed, 27 Apr 2022 20:24:03 +0000
Message-ID: <170346.rc860214661@nixpkgs.nixlore.dev>
In-Reply-To: <170346.patch.82b0b2465c67@nixpkgs.nixlore.dev>
References: <170346@nixpkgs.nixlore.dev> <170346.patch.82b0b2465c67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170346#discussion_r860214661
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/archivy/default.nix b/pkgs/applications/misc/archivy/default.nix
> @@ -49,21 +49,9 @@ buildPythonApplication rec {
> [...]
> -      --replace 'requests ==' 'requests >=' \
> -      --replace 'validators ==' 'validators >=' \
> -      --replace 'flask-login == ' 'flask-login >= ' \
> -      --replace 'tinydb ==' 'tinydb >=' \
> -      --replace 'Flask_WTF == 0.14.3' 'Flask_WTF' \
> -      --replace 'Flask ==' 'Flask >='
> -  '';
> +  nativeBuildInputs = [ fixPythonDepsHook ];

I was avoiding including this in the `buildPython{Application,Package}` by default, but since this PR is already generating a mass rebuild maybe I will just go and put it there instead.
