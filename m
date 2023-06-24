From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: buildDotnetModule: exclude local references in fetch-deps
Date: Sat, 24 Jun 2023 00:15:20 +0000
Message-ID: <239382.rc1240535510@nixpkgs.nixlore.dev>
In-Reply-To: <239382.rc1240424983@nixpkgs.nixlore.dev>
References: <239382@nixpkgs.nixlore.dev> <239382.rc1240424983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239382#discussion_r1240535510
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -41,6 +41,7 @@
>    # Unfortunately, dotnet has no method for doing this automatically.
>    # If unset, all executables in the projects root will get installed. This may cause bloat!
>  , executables ? null
> +, dontPublish ? false

`packNupkg` isn't used in nixpkgs outside of the test project, so I think it would be safe to disable publish when packing.

However, I imagined long-term that there'd be a separate outputs for loose builds and nupkgs.
