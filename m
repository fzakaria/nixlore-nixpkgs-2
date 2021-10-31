From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcoredbg: init at 1.2.0-825
Date: Sun, 31 Oct 2021 22:55:10 +0000
Message-ID: <103940.rc739888123@nixpkgs.nixlore.dev>
In-Reply-To: <103940.patch.eba0510e180c@nixpkgs.nixlore.dev>
References: <103940@nixpkgs.nixlore.dev> <103940.patch.eba0510e180c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103940#discussion_r739888123
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/netcoredbg/default.nix b/pkgs/development/tools/misc/netcoredbg/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  version = "1.2.0-825";
> +
> +  # according to CMakeLists.txt, this should be 3.1 even when building for .NET 5
> +  coreclr-version = dotnetCorePackages.runtime_3_1.version;
> +  coreclr-src = fetchFromGitHub {
> +    owner = "dotnet";
> +    repo = "coreclr";
> +    rev = "v${coreclr-version}";

If `dotnetCorePackages.runtime_3_1.version` changes, the checksum would get invalidated. Can we pin this instead?
