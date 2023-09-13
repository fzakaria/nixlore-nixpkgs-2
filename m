From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre-web: fix static environ method in tornado
Date: Wed, 13 Sep 2023 07:13:45 +0000
Message-ID: <253564.rc1324075496@nixpkgs.nixlore.dev>
In-Reply-To: <253564.rc1322407951@nixpkgs.nixlore.dev>
References: <253564@nixpkgs.nixlore.dev> <253564.rc1322407951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253564#discussion_r1324075496
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/calibre-web/default.nix b/pkgs/servers/calibre-web/default.nix
> @@ -63,6 +63,8 @@ python.pkgs.buildPythonApplication rec {
>      # and exit. This is gonna be used to configure calibre-web declaratively, as most of its configuration parameters
>      # are stored in the DB.
>      ./db-migrations.patch
> +    # environ in tornado.wsgi.WSGIContainer no longer a static method from 6.3 version
> +    ./static_environ.patch

I think we can merge this anyway,  since it's a broken package now.  And any better solution can be discussed in new PRs which trying to remove patches
