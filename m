From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongoDB: Enable 6.0 update for darwin
Date: Tue, 25 Oct 2022 14:18:45 +0000
Message-ID: <197499.rc1004553063@nixpkgs.nixlore.dev>
In-Reply-To: <197499.rc1004006008@nixpkgs.nixlore.dev>
References: <197499@nixpkgs.nixlore.dev> <197499.rc1004006008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197499#discussion_r1004553063
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/mongodb.nix b/pkgs/servers/nosql/mongodb/mongodb.nix
> @@ -121,14 +121,14 @@ in stdenv.mkDerivation rec {
>      # fix environment variable reading
>      substituteInPlace SConstruct \
>          --replace "env = Environment(" "env = Environment(ENV = os.environ,"
> -   '' + lib.optionalString (versionAtLeast version "4.4" && versionOlder version "4.6") ''

This would only exclude mongoDB v4.5.. I'm not sure whether this was the intended purpose since 4.5 would have been a development release. These were explicitly tagged as not production ready by the official mongoDB resources: https://www.mongodb.com/docs/manual/reference/versioning/#historical-releases.
In addition, looking at `all-packages.nix` we don't seem to have been providing 4.5 historically anyway.
