From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ideamaker: init at 4.0.1
Date: Tue, 01 Dec 2020 11:02:42 +0000
Message-ID: <105520.rc533322998@nixpkgs.nixlore.dev>
In-Reply-To: <105520.rc533133886@nixpkgs.nixlore.dev>
References: <105520@nixpkgs.nixlore.dev> <105520.rc533133886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105520#discussion_r533322998
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ideamaker/default.nix b/pkgs/applications/misc/ideamaker/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  buildInputs = [
> +    curl
> +    gcc.cc.lib
> +    libGLU
> +    libcork
> +    qt5.qtbase
> +    qt5.qtserialport
> +    quazip_qt4

If I try to use `libsForQt5.quazip` then `autoPatchElf` breaks b/c it's looking for `libquazip.so.1` and not `libquazip5.so.1`. If I use `patchelf` to replace one with the other the program immediately segfaults.

So my guess is it really does want the qt4 quazip.
