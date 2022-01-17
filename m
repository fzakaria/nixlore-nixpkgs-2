From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongodb: fix 3.4 evaluation, mark others < 4.2 as broken
Date: Mon, 17 Jan 2022 06:28:38 +0000
Message-ID: <155194.rc785665612@nixpkgs.nixlore.dev>
In-Reply-To: <155194.patch.5319a7b0df42@nixpkgs.nixlore.dev>
References: <155194@nixpkgs.nixlore.dev> <155194.patch.5319a7b0df42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155194#discussion_r785665612
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/v4_0.nix b/pkgs/servers/nosql/mongodb/v4_0.nix
> @@ -14,4 +14,5 @@ in buildMongoDB {
>    patches =
>      [ ./forget-build-dependencies.patch ./mozjs-45_fix-3-byte-opcode.patch ]
>      ++ lib.optionals stdenv.isDarwin [ ./asio-no-experimental-string-view.patch ];
> +  broken = true;

I would leave v4.0, per https://www.mongodb.com/support-policy/lifecycles is not yet EOL'ed.
