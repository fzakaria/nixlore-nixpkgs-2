From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: Remove dev dependencies from closure
Date: Sat, 09 Dec 2023 18:42:55 +0000
Message-ID: <179962.rc1421505071@nixpkgs.nixlore.dev>
In-Reply-To: <179962.rc1421441087@nixpkgs.nixlore.dev>
References: <179962@nixpkgs.nixlore.dev> <179962.rc1421441087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179962#discussion_r1421505071
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
> @@ -87,7 +99,6 @@ let
>        "--with-libxml"
>        "--with-icu"
>        "--sysconfdir=/etc"
> -      "--libdir=$(lib)/lib"

We previously passed `setOutputFlags = false;` so we had to set it explicitly. Now that I removed it, multiple-outputs hook passes this for us.
