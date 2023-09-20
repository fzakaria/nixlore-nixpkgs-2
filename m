From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] node-manta: 5.3.2 -> 5.4.1
Date: Wed, 20 Sep 2023 14:59:30 +0000
Message-ID: <256160.rc1331769454@nixpkgs.nixlore.dev>
In-Reply-To: <256160.rc1331676148@nixpkgs.nixlore.dev>
References: <256160@nixpkgs.nixlore.dev> <256160.rc1331676148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256160#discussion_r1331769454
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/manta/default.nix b/pkgs/tools/admin/manta/default.nix
> @@ -1,41 +1,35 @@
> [...]
>  buildNpmPackage rec {
> -  pname = "manta";
> -  inherit (source) version;
> -
> -  src = fetchurl {
> -    url = "https://registry.npmjs.org/${pname}/-/${source.filename}";
> -    hash = source.integrity;
> +  pname = "node-manta";

With `pname = "manta"`, borg skipped `passthru.tests.version`. Do you know how to keep `pname = "manta"` and tell ofborg to use `node-manta` for tests?
