From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubo-migrator: add migration from 12 to 13
Date: Tue, 31 Jan 2023 18:12:15 +0000
Message-ID: <209304.rc1092312194@nixpkgs.nixlore.dev>
In-Reply-To: <209304.rc1086548630@nixpkgs.nixlore.dev>
References: <209304@nixpkgs.nixlore.dev> <209304.rc1086548630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209304#discussion_r1092312194
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/kubo-migrator/all-migrations.nix b/pkgs/applications/networking/kubo-migrator/all-migrations.nix
> @@ -23,8 +23,9 @@ let
>    };

looks complicated, because `buildGoModule.overrideGoAttrs` is missing in nixpkgs (also because i added lots of noise in my comments and drafts...)

but "usually" in nixpkgs, we create one base derivation, and from there, create multiple derivations using overrideAttrs

creating intermediary derivations (like youre doing) i would call an anti-pattern, because its a waste of disk space... but at the end of the day, it should "just work", so feel free to merge ; )
