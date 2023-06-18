From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-credential-manager: init at 2.1.2
Date: Sun, 18 Jun 2023 16:26:41 +0000
Message-ID: <236850.rc1233334862@nixpkgs.nixlore.dev>
In-Reply-To: <236850.patch.fe8e9b8926f1@nixpkgs.nixlore.dev>
References: <236850@nixpkgs.nixlore.dev> <236850.patch.fe8e9b8926f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236850#discussion_r1233334862
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-credential-manager/default.nix b/pkgs/applications/version-management/git-credential-manager/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  projectFile = "src/shared/Git-Credential-Manager/Git-Credential-Manager.csproj";
> +  nugetDeps = ./deps.nix;
> +  dotnet-sdk = dotnetCorePackages.sdk_6_0;
> +  dotnet-runtime = dotnetCorePackages.runtime_6_0;
> +  dotnetInstallFlags = [ "--framework" "net6.0" ];
> +  executables = [ "git-credential-manager" ];
> +
> +  runtimeDeps = [ fontconfig ] ++ (lib.optionals withGuiSupport [ libX11 libICE libSM ]) ++ (lib.optional withLibsecretSupport libsecret);

```suggestion
  runtimeDeps = [ fontconfig ]
    ++ lib.optionals withGuiSupport [ libX11 libICE libSM ]
    ++ lib.optional withLibsecretSupport libsecret;
```
