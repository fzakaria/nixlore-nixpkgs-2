From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongoDB: Enable 6.0 update for darwin
Date: Tue, 25 Oct 2022 09:15:16 +0000
Message-ID: <197499.rc1004218402@nixpkgs.nixlore.dev>
In-Reply-To: <197499.rc1004006915@nixpkgs.nixlore.dev>
References: <197499@nixpkgs.nixlore.dev> <197499.rc1004006915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197499#discussion_r1004218402
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/mongodb.nix b/pkgs/servers/nosql/mongodb/mongodb.nix
> @@ -121,14 +121,14 @@ in stdenv.mkDerivation rec {
> [...]
>      # Fix debug gcc 11 and clang 12 builds on Fedora
>      # https://github.com/mongodb/mongo/commit/e78b2bf6eaa0c43bd76dbb841add167b443d2bb0.patch
>      substituteInPlace src/mongo/db/query/plan_summary_stats.h --replace '#include <string>' '#include <optional>
>      #include <string>'
>      substituteInPlace src/mongo/db/exec/plan_stats.h --replace '#include <string>' '#include <optional>
>      #include <string>'
> -  '' + lib.optionalString stdenv.isDarwin ''
> +  '' + lib.optionalString (stdenv.isDarwin && versionOlder version "6.0") ''

Don't think so. This is basically saying that starting with mongoDB v6 that `substituteInPlace` statement is not needed anymore. So versions <6.0 should continue to work as they will receive the patch.
