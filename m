From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcoredbg: init at 1.2.0-825
Date: Tue, 26 Oct 2021 21:36:41 +0000
Message-ID: <103940.rc736940766@nixpkgs.nixlore.dev>
In-Reply-To: <103940.rc736119893@nixpkgs.nixlore.dev>
References: <103940@nixpkgs.nixlore.dev> <103940.rc736119893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103940#discussion_r736940766
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/netcoredbg/default.nix b/pkgs/development/tools/misc/netcoredbg/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +    projectFile = "src/managed/ManagedPart.csproj";
> +    nugetDeps = ./deps.nix;
> +
> +    executables = [];
> +  };
> +in
> +stdenvNoCC.mkDerivation {

I think just the final one should be fine, as it's the only one exposed to the end user.
