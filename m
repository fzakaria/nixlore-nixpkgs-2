From: "vamega" <vamega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyrosimple: init at 2.7.0
Date: Thu, 06 Apr 2023 17:31:14 +0000
Message-ID: <223712.rc1160077977@nixpkgs.nixlore.dev>
In-Reply-To: <223712.rc1159565557@nixpkgs.nixlore.dev>
References: <223712@nixpkgs.nixlore.dev> <223712.rc1159565557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223712#discussion_r1160077977
X-GitHub-Login: vamega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/pyrosimple/default.nix b/pkgs/applications/networking/p2p/pyrosimple/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://kannibalox.github.io/pyrosimple/";
> +    description = "A rTorrent client and Python 3 fork of the pyrocore tools";
> +    license = licenses.gpl3Plus;
> +    changelog = "https://github.com/kannibalox/pyrosimple/blob/v${version}/CHANGELOG.md";
> +    platforms   = platforms.all;

It'll work without `inotify` on other platforms.
It's listed [upstream as an optional dependency](https://github.com/kannibalox/pyrosimple/blob/6fee78e6342890c6503935a73f698abd4c6f5441/pyproject.toml#L43).

The functionality dependent on file system monitoring doesn't work, but otherwise it works fine.

I _think_ moving the dependencies to an argument, and having `inotify` omitted if the platform is not linux would be the right way to do this.
