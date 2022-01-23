From: "dmacvicar" <dmacvicar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix loading of libcrypto when using salt-ssh
Date: Sun, 23 Jan 2022 11:30:10 +0000
Message-ID: <153529.rc790263109@nixpkgs.nixlore.dev>
In-Reply-To: <153529.rc780815581@nixpkgs.nixlore.dev>
References: <153529@nixpkgs.nixlore.dev> <153529.rc780815581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153529#discussion_r790263109
X-GitHub-Login: dmacvicar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/salt/fix-libcrypto-loading.patch b/pkgs/tools/admin/salt/fix-libcrypto-loading.patch
> @@ -1,13 +1,13 @@
> [...]
>       """
> --    return cdll.LoadLibrary(_find_libcrypto())
> -+    return cdll.LoadLibrary('@libcrypto@')
> ++    try:
> ++        return cdll.LoadLibrary('@libcrypto@')
> ++    except OSError:
> ++        pass
> +     return cdll.LoadLibrary(_find_libcrypto())

Feel free to change it. There may be many permutations of the code that do the same. I like the current version because it makes explicit we are trying a non-default location and ignoring if it does not work. The usual location stays indented at the top level.
