From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildFlutterApplication: Wrap buildDartApplication
Date: Fri, 12 May 2023 15:14:51 +0000
Message-ID: <231483.c1545904432@nixpkgs.nixlore.dev>
In-Reply-To: <231483@nixpkgs.nixlore.dev>
References: <231483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231483#issuecomment-1545904432
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey!
> 
> May I ask why the deps list is required? My understanding was that fetching them being a FOD means that `depsHash` is everything that's needed, but that flutter apps need them because the sdk has additional stuff.

The deps list is used by `buildDartApplication` to work out which dependencies are in use by the application, and apply their corresponding package overrides.

For example, applications that use [`package:olm`](https://pub.dev/packages/olm) need [the olm library](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/libraries/olm/default.nix), so there's a [package override to add it to `runtimeDependencies`](https://github.com/NixOS/nixpkgs/blob/16bac62854a283e61f091af1712e169a3ae7e42f/pkgs/development/compilers/dart/package-overrides/olm/default.nix).

This allows Dart and Flutter apps with common dependencies to share derivation properties without repetition.
