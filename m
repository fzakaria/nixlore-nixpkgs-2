From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] activitywatch: init at 0.12.2
Date: Fri, 25 Nov 2022 23:29:14 +0000
Message-ID: <202935.rc1032709672@nixpkgs.nixlore.dev>
In-Reply-To: <202935.patch.c175aa624b32@nixpkgs.nixlore.dev>
References: <202935@nixpkgs.nixlore.dev> <202935.patch.c175aa624b32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202935#discussion_r1032709672
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/activitywatch/default.nix b/pkgs/applications/office/activitywatch/default.nix
> @@ -0,0 +1,157 @@
> [...]
> +
> +    postPatch = ''
> +      sed -E 's#PyQt6 = "6.3.1"#PyQt6 = "^6.4.0"#g' -i pyproject.toml
> +    '';
> +
> +    postInstall = ''
> +      install -D resources/aw-qt.desktop $out/share/applications/aw-qt.desktop
> +      install -D resources/aw-qt.desktop $out/etc/xdg/autostart/aw-qt.desktop

```suggestion
```
This should be part of a possible module instead of the package itself.
