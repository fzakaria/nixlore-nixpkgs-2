From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre-web: fix static environ method in tornado
Date: Tue, 12 Sep 2023 05:31:12 +0000
Message-ID: <253564.rc1322407951@nixpkgs.nixlore.dev>
In-Reply-To: <253564.patch.c53fc9a1e40b@nixpkgs.nixlore.dev>
References: <253564@nixpkgs.nixlore.dev> <253564.patch.c53fc9a1e40b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253564#discussion_r1322407951
X-GitHub-Login: natsukium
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

I think the patch is the right way, but since this is an application, how about pinning the tornado like sqlalchemy?
If upstream takes a long time to support tornado 6.3, it may be a pain to maintain the patches.
