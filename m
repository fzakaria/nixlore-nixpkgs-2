From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ps3-disc-dumper: init at 3.2.3
Date: Fri, 05 Aug 2022 20:28:13 +0000
Message-ID: <182972.rc939205403@nixpkgs.nixlore.dev>
In-Reply-To: <182972.patch.d4ebb556546b@nixpkgs.nixlore.dev>
References: <182972@nixpkgs.nixlore.dev> <182972.patch.d4ebb556546b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182972#discussion_r939205403
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/ps3-disc-dumper/default.nix b/pkgs/tools/games/ps3-disc-dumper/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    repo = "ps3-disc-dumper";
> +    rev = "v${version}";
> +    sha256 = "sha256-m3TS9H6cbEAHn6PvYQDMzdKdnOnDSM4lxCTdHBCXLV4=";
> +  };
> +
> +  selfContainedBuild = true;
> +
> +  projectFile = [ "UI.Console/UI.Console.csproj" ];

This doesn't need to be a list:
```suggestion
  projectFile = "UI.Console/UI.Console.csproj";
```
