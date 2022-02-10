From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formula: init at 2.0
Date: Thu, 10 Feb 2022 21:08:43 +0000
Message-ID: <157626.rc804108526@nixpkgs.nixlore.dev>
In-Reply-To: <157626.patch.7f94906083b3@nixpkgs.nixlore.dev>
References: <157626@nixpkgs.nixlore.dev> <157626.patch.7f94906083b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157626#discussion_r804108526
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/formula/default.nix b/pkgs/applications/science/logic/formula/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    rev = "60dd3d91d931a795fa9fe6b6054f63e03cec9d28";
> +    sha256 = "sha256-7odYV4FtImzX3vMUfO7sPlXkw6mOkZOFbnQLpJDXJc4=";
> +  };
> +
> +  nugetDeps = ./nuget.nix;
> +  projectFile = "Src/CommandLine/CommandLine.csproj";
> +
> +  makeWrapperArgs = "--set PATH ${dotnet-sdk_5}/bin";

This flag isn't used currently, since we manually wrap the program. I don't think it should be required anyway, but if it is you can do something like this when wrapping:

```bash
makeWrapper ... \
  ''${makeWrapperArgs[@]}
```

Or just set it manually of course :)

On x86_64-linux it isn't required at least.
