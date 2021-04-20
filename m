From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wemux: init at 2021-04-16
Date: Tue, 20 Apr 2021 17:12:23 +0000
Message-ID: <119964.rc616883751@nixpkgs.nixlore.dev>
In-Reply-To: <119964.patch.b4a87f0ef014@nixpkgs.nixlore.dev>
References: <119964@nixpkgs.nixlore.dev> <119964.patch.b4a87f0ef014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119964#discussion_r616883751
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/wemux/default.nix b/pkgs/tools/misc/wemux/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    substituteInPlace wemux --replace tmux ${tmux}/bin/tmux
> +
> +    # change default config location to /etc/wemux.conf
> +    substituteInPlace wemux --replace "/usr/local/etc" "/etc"
> +    substituteInPlace man/wemux.1 --replace "/usr/local/etc" "/etc"

```suggestion
    substituteInPlace wemux \
      --replace tmux ${tmux}/bin/tmux \
      --replace "/usr/local/etc" "/etc"
    substituteInPlace man/wemux.1 --replace "/usr/local/etc" "/etc"
```
