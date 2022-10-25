From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongoDB: Enable 6.0 update for darwin
Date: Tue, 25 Oct 2022 05:17:00 +0000
Message-ID: <197499.rc1004006008@nixpkgs.nixlore.dev>
In-Reply-To: <197499.patch.9a99aff2f343@nixpkgs.nixlore.dev>
References: <197499@nixpkgs.nixlore.dev> <197499.patch.9a99aff2f343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197499#discussion_r1004006008
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/mongodb.nix b/pkgs/servers/nosql/mongodb/mongodb.nix
> @@ -121,14 +121,14 @@ in stdenv.mkDerivation rec {
>      # fix environment variable reading
>      substituteInPlace SConstruct \
>          --replace "env = Environment(" "env = Environment(ENV = os.environ,"
> -   '' + lib.optionalString (versionAtLeast version "4.4" && versionOlder version "4.6") ''

versionOlder is needed here anymore?
