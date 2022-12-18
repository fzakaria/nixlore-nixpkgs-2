From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsautocomplete: init at 0.58.2
Date: Sun, 18 Dec 2022 10:01:44 +0000
Message-ID: <206407.rc1051567274@nixpkgs.nixlore.dev>
In-Reply-To: <206407.rc1051564645@nixpkgs.nixlore.dev>
References: <206407@nixpkgs.nixlore.dev> <206407.rc1051564645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206407#discussion_r1051567274
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fsautocomplete/default.nix b/pkgs/development/tools/fsautocomplete/default.nix
> @@ -0,0 +1,53 @@
> +{ buildDotnetModule, mkNugetDeps, emptyFile, lib, dotnet-sdk }:

I've tried to do it, but it turned to be quite difficult. Unhelpfully, this package itself uses another tool - paket - for managing its nuget dependencies, so it's a bit of a chicken and egg problem. I guess we can use this "binary" install approach as a stage-1 and later develop another method for building tools from sources.
