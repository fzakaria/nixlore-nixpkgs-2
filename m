From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] setuptoolsDepsVersionHook: init
Date: Thu, 28 Apr 2022 14:05:15 +0000
Message-ID: <170346.rc860934046@nixpkgs.nixlore.dev>
In-Reply-To: <170346.rc860214661@nixpkgs.nixlore.dev>
References: <170346@nixpkgs.nixlore.dev> <170346.rc860214661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170346#discussion_r860934046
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

This is generating some infinity recursion issues. It probably can be fixed, but I think it is fine for now for it to be imported only when people want.
