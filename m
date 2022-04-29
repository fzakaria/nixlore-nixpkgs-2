From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonRelaxDepsHook: init
Date: Fri, 29 Apr 2022 08:48:55 +0000
Message-ID: <170813.rc861595599@nixpkgs.nixlore.dev>
In-Reply-To: <170813.rc861489650@nixpkgs.nixlore.dev>
References: <170813@nixpkgs.nixlore.dev> <170813.rc861489650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170813#discussion_r861595599
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/archivy/default.nix b/pkgs/applications/misc/archivy/default.nix
> @@ -49,21 +50,9 @@ buildPythonApplication rec {
> [...]
> -      --replace 'flask-login == ' 'flask-login >= ' \
> -      --replace 'tinydb ==' 'tinydb >=' \
> -      --replace 'Flask_WTF == 0.14.3' 'Flask_WTF' \
> -      --replace 'Flask ==' 'Flask >='
> -  '';
> +  nativeBuildInputs = [ wheelDepsVersionsHook ];
> +
> +  relaxPythonDeps = true;

Ah sure 😅 .

Yeah, I still don't think if I found an actual user case for `removePythonDeps = true;`. I mostly implemented it to keep the interface consistent.
