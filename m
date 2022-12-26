From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepgit: init at 4.3
Date: Mon, 26 Dec 2022 08:20:01 +0000
Message-ID: <207812.rc1057129965@nixpkgs.nixlore.dev>
In-Reply-To: <207812.patch.7724ff072135@nixpkgs.nixlore.dev>
References: <207812@nixpkgs.nixlore.dev> <207812.patch.7724ff072135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207812#discussion_r1057129965
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/deepgit/default.nix b/pkgs/applications/version-management/deepgit/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +      startupNotify = true;
> +      startupWMClass = desktopName;
> +      exec = pname;
> +      mimeTypes = [
> +        "x-scheme-handler/${pname}"
> +        "x-scheme-handler/sourcetree"
> +      ];
> +      icon = pname;

Would be nice to un-inline this:
```nix
desktopItem = makeDesktopItem { /* ... */ };
installPhase = ''
  ln -s $desktopItem/share/applications $out/share
'';
```
