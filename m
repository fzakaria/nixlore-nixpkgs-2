From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: buildDotnetModule: exclude local references in fetch-deps
Date: Fri, 23 Jun 2023 21:35:40 +0000
Message-ID: <239382.rc1240424983@nixpkgs.nixlore.dev>
In-Reply-To: <239382.patch.09a2fadbcce6@nixpkgs.nixlore.dev>
References: <239382@nixpkgs.nixlore.dev> <239382.patch.09a2fadbcce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239382#discussion_r1240424983
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -41,6 +41,7 @@
>    # Unfortunately, dotnet has no method for doing this automatically.
>    # If unset, all executables in the projects root will get installed. This may cause bloat!
>  , executables ? null
> +, dontPublish ? false

Do we need this flag? I think dotnet publish should not be run when `packNupkg` is true. If this works, are there any uses of this flag that aren't handled by `dontDotnetInstall`?
