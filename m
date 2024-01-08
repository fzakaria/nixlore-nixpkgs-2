From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Mon, 08 Jan 2024 23:27:45 +0000
Message-ID: <190129.rc1445470890@nixpkgs.nixlore.dev>
In-Reply-To: <190129.rc1445451119@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev> <190129.rc1445451119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r1445470890
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/sdk/vmr.nix b/pkgs/development/compilers/dotnet/sdk/vmr.nix
> @@ -0,0 +1,189 @@
> [...]
> +    # before being patched in fixup
> +
> +    # Nuget needs a writable home dir.
> +
> +    version= \
> +    CLR_CC=$(command -v clang) \
> +    CLR_CXX=$(command -v clang++) \
> +    HOME=$(pwd)/fake-home \

I can do this, but it'll leak in a nix-shell (e.g. fetch-deps).  If it has a trap is that still preferable?
