From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formula: init at 2.0
Date: Wed, 09 Feb 2022 04:04:07 +0000
Message-ID: <157626.rc802251615@nixpkgs.nixlore.dev>
In-Reply-To: <157626.patch.7f94906083b3@nixpkgs.nixlore.dev>
References: <157626@nixpkgs.nixlore.dev> <157626.patch.7f94906083b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157626#discussion_r802251615
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/formula/default.nix b/pkgs/applications/science/logic/formula/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  makeWrapperArgs = "--set PATH ${dotnet-sdk_5}/bin";
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    makeWrapper ${dotnet-sdk_5}/bin/dotnet $out/bin/formula \
> +      --add-flags "$out/bin/formula"

`$out/bin/formula` does not exist yet, that is what this wrapper will become. Because of that you cant use it as a flag, since itll just be referencing itself.
```suggestion
    makeWrapper ${dotnet-sdk_5}/bin/dotnet $out/bin/formula \
      --add-flags "$out/lib/formula-dotnet/CommandLine.dll"
```
