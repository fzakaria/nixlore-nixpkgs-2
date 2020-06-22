From: "cfsmp3" <cfsmp3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libprom: init at 0.1.1
Date: Mon, 22 Jun 2020 22:37:04 +0000
Message-ID: <90706.rc443863060@nixpkgs.nixlore.dev>
In-Reply-To: <90706.rc442089406@nixpkgs.nixlore.dev>
References: <90706@nixpkgs.nixlore.dev> <90706.rc442089406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90706#discussion_r443863060
X-GitHub-Login: cfsmp3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libprom/default.nix b/pkgs/development/libraries/libprom/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +  doCheck = false;
> +
> +  patches = [
> +     # Required so CMAKE_INSTALL_PREFIX is honored, otherwise it
> +     # installs headers in /usr/include (absolute)
> +    ./fix-install-dir.patch

@jtojnar @cole-h That patch does not apply correctly to 0.1.1 I'm afraid.
```
applying patch /nix/store/karlwcmlzva7f9h9y90nqrjah07jg6yl-0c15e7e45ad0c3726593591fdd7d8f2fde845fe3.patch
patching file prom/CMakeLists.txt
Hunk #1 FAILED at 136.
1 out of 1 hunk FAILED -- saving rejects to file prom/CMakeLists.txt.rej
```
Since that patch upstream has been merged already maybe we can just merge this as is and completely remove patching as soon as they release a new version?
