From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python: rename internal parameters related to splicing and fix splicing
Date: Sat, 28 Nov 2020 16:33:34 +0000
Message-ID: <105155.rc532058452@nixpkgs.nixlore.dev>
In-Reply-To: <105155.patch.455774e54666@nixpkgs.nixlore.dev>
References: <105155@nixpkgs.nixlore.dev> <105155.patch.455774e54666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105155#discussion_r532058452
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
> @@ -99,7 +99,8 @@ with pkgs;
>          inherit sourceVersion;
>          pythonAtLeast = lib.versionAtLeast pythonVersion;
>          pythonOlder = lib.versionOlder pythonVersion;
> -        inherit hasDistutilsCxxPatch pythonForBuild;
> +        inherit hasDistutilsCxxPatch;
> +        pythonForBuild = pythonOnBuildForHost;

Maybe we add a comment here saying the `ForXx` mismatch is intentional and should be fixed by renaming `pythonForBuild`?
