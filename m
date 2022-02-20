From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] home-assistant: custom components and lovelace modules
Date: Sun, 20 Feb 2022 20:36:56 +0000
Message-ID: <160346.rc810681162@nixpkgs.nixlore.dev>
In-Reply-To: <160346.rc810661877@nixpkgs.nixlore.dev>
References: <160346@nixpkgs.nixlore.dev> <160346.rc810661877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160346#discussion_r810681162
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/patches/static-symlinks.patch b/pkgs/servers/home-assistant/patches/static-symlinks.patch
> @@ -0,0 +1,37 @@
> [...]
> ++        self, url_path: str, path: str, cache_headers: bool = True, follow_symlinks: bool = False
> +     ) -> None:
> +         """Register a folder or file to serve as a static path."""
> +         if os.path.isdir(path):
> +             if cache_headers:
> +                 resource: CachingStaticResource | web.StaticResource = (
> +-                    CachingStaticResource(url_path, path)
> ++                    CachingStaticResource(url_path, path, follow_symlinks=follow_symlinks)

No, it wasn't heated at all. This is about burned ground.

No strong opinion about making the patch conditional. I'd think our hardening would contain most problems.
