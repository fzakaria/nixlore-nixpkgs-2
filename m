From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: allow fetching dependencies at compile time
Date: Tue, 15 Mar 2022 02:46:12 +0000
Message-ID: <162548.rc826534178@nixpkgs.nixlore.dev>
In-Reply-To: <162548.patch.bfe6e8baa318@nixpkgs.nixlore.dev>
References: <162548@nixpkgs.nixlore.dev> <162548.patch.bfe6e8baa318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162548#discussion_r826534178
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/dotnet.section.md b/doc/languages-frameworks/dotnet.section.md
> @@ -99,7 +100,15 @@ To package Dotnet applications, you can use `buildDotnetModule`. This has simila
>  * `dotnetPackFlags` can be used to pass flags to `dotnet pack`. Used only if `packNupkg` is set to `true`.
>  * `dotnetFlags` can be used to pass flags to all of the above phases.
>  
> -When packaging a new application, you need to fetch it's dependencies. You can set `nugetDeps` to an empty string to make the derivation temporarily evaluate, and then run `nix-build -A package.passthru.fetch-deps` to generate it's dependency fetching script. After running the script, you should have the location of the generated lockfile printed to the console. This can be copied to a stable directory. Note that if either `projectFile` or `nugetDeps` are unset, this script cannot be generated!
> +When packaging a new application, you need to fetch and lock it's Nuget dependencies. `buildDotnetModule` has two ways of handling this:

`it's` -> `its`
