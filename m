From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcoredbg: init at 1.2.0-825
Date: Tue, 26 Oct 2021 11:57:58 +0000
Message-ID: <103940.rc736459711@nixpkgs.nixlore.dev>
In-Reply-To: <103940.rc736124438@nixpkgs.nixlore.dev>
References: <103940@nixpkgs.nixlore.dev> <103940.rc736124438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103940#discussion_r736459711
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/netcoredbg/default.nix b/pkgs/development/tools/misc/netcoredbg/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  inherit pname version;
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  buildCommand = ''
> +    mkdir -p $out
> +    cp ${unmanaged}/* $out
> +    cp ${managed}/lib/netcoredbg/* $out

As far as I can tell, netcoredbg always searches in the parent directory of the executable, and there's no way to override this. If the build is fully orchestrated by CMake, the DLLs would get installed to `CMAKE_INSTALL_PREFIX`. Should I keep this as-is, patch netcoredbg, or install to `share/netcoredbg` and symlink `bin/netcoredbg` to `../share/netcoredbg/bin/netcoredbg`?
