From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marksman: init at 2022-12-28
Date: Wed, 09 Nov 2022 18:26:16 +0000
Message-ID: <193682.rc1018280453@nixpkgs.nixlore.dev>
In-Reply-To: <193682.patch.b918af263b69@nixpkgs.nixlore.dev>
References: <193682@nixpkgs.nixlore.dev> <193682.patch.b918af263b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193682#discussion_r1018280453
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/marksman/default.nix b/pkgs/development/tools/marksman/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  patches = [ ./patches/0001-revert-embed-git-commit-into-the-version.patch ];
> +
> +  projectFile = "Marksman/Marksman.fsproj";
> +
> +  doCheck = true;
> +  testProjectFile = "Tests/Tests.fsproj";
> +
> +  nugetDeps = ./deps.nix;

Since this is a relatively complex update process, it would be really nice if there were an [update script](https://nixos.org/manual/nixpkgs/stable/#var-passthru-updateScript) for this one, especially if you don't intend to maintain it yourself.

I've never used dotnet either, but I imagine it wouldn't be too hard to do the nuget fetching in a script?
