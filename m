From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formula: init at 2.0
Date: Thu, 10 Feb 2022 22:31:35 +0000
Message-ID: <157626.rc804184857@nixpkgs.nixlore.dev>
In-Reply-To: <157626.patch.7f94906083b3@nixpkgs.nixlore.dev>
References: <157626@nixpkgs.nixlore.dev> <157626.patch.7f94906083b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157626#discussion_r804184857
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/formula/default.nix b/pkgs/applications/science/logic/formula/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    sha256 = "sha256-7odYV4FtImzX3vMUfO7sPlXkw6mOkZOFbnQLpJDXJc4=";
> +  };
> +
> +  nugetDeps = ./nuget.nix;
> +  projectFile = "Src/CommandLine/CommandLine.csproj";
> +
> +  postInstall = ''
> +    makeWrapper ${dotnetCorePackages.sdk_5_0}/bin/dotnet $out/bin/formula \

You could actually use `dotnetCorePackages.runtime_5_0`, that way we don't have to pull in compiler stuff at runtime.
