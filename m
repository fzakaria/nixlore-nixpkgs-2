From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mongodb: fixes build and sanitize package
Date: Mon, 12 Sep 2022 00:12:30 +0000
Message-ID: <172009.rc967910954@nixpkgs.nixlore.dev>
In-Reply-To: <172009.rc967846790@nixpkgs.nixlore.dev>
References: <172009@nixpkgs.nixlore.dev> <172009.rc967846790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172009#discussion_r967910954
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/mongodb.nix b/pkgs/servers/nosql/mongodb/mongodb.nix
> @@ -133,7 +133,7 @@ in stdenv.mkDerivation rec {
>      description = "A scalable, high-performance, open source NoSQL database";
>      homepage = "http://www.mongodb.org";
>      inherit license;
> -
> +    knownVulnerabilities =  if (versionAtLeast version "4.0") then [] else [ "EOLed version, please check https://www.mongodb.com/support-policy/lifecycles and official docs on how to upgrade" ];

Answered above.
