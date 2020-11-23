From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pgweb, a light and fast web-based PostgreSQL database browser
Date: Mon, 23 Nov 2020 08:24:27 +0000
Message-ID: <104597.rc528531352@nixpkgs.nixlore.dev>
In-Reply-To: <104597.rc528424180@nixpkgs.nixlore.dev>
References: <104597@nixpkgs.nixlore.dev> <104597.rc528424180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104597#discussion_r528531352
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/pgweb/default.nix b/pkgs/development/tools/database/pgweb/default.nix
> @@ -0,0 +1,26 @@
> +{ buildGoPackage, fetchFromGitHub, lib }:

lib is exposed as a top-level "package" so injection will work for it, maintainers, platforms and so on are nested fields, so they can't be injected by callPackage.

So yes you inject lib, and then you use it to build the meta field (and potentially to call other functions)
