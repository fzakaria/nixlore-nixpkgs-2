From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python.pkgs.jinja2: fix build of both python and documentation
Date: Mon, 01 May 2023 13:30:38 +0000
Message-ID: <229204.rc1181572365@nixpkgs.nixlore.dev>
In-Reply-To: <229204.rc1181430540@nixpkgs.nixlore.dev>
References: <229204@nixpkgs.nixlore.dev> <229204.rc1181430540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229204#discussion_r1181572365
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
> @@ -64,7 +64,7 @@ buildPythonPackage rec {
>      alabaster
>      docutils
>      imagesize
> -    jinja2
> +    (jinja2.override { enableDocumentation = false; })

To avoid infinity loops. jinja2 docs depends on sphinx, sphinx depends on jinja, so you can't build sphinx with jinja that includes documentation.
