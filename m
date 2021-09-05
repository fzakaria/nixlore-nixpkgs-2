From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hg-git: 0.8.12 -> 0.9.0
Date: Sun, 05 Sep 2021 10:26:17 +0000
Message-ID: <110832.rc702402145@nixpkgs.nixlore.dev>
In-Reply-To: <110832@nixpkgs.nixlore.dev>
References: <110832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110832#discussion_r702402145
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/mercurial/default.nix b/pkgs/applications/version-management/mercurial/default.nix
> @@ -22,6 +22,8 @@ in python3Packages.buildPythonApplication rec {
>    buildInputs = [ makeWrapper docutils unzip ]
>      ++ lib.optionals stdenv.isDarwin [ ApplicationServices ];
>  
> +  propagatedBuildInputs = [ hg-git dulwich ];

You shouldn't add this here; hg-git should use the mercurial.withExtensions mechanism.
