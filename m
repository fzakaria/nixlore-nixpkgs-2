From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparrow-wifi: init at 0-unstable-2024-07-25
Date: Tue, 07 Jan 2025 09:55:37 +0000
Message-ID: <259584.rc1905195325@nixpkgs.nixlore.dev>
In-Reply-To: <259584.patch.0678e168f451@nixpkgs.nixlore.dev>
References: <259584@nixpkgs.nixlore.dev> <259584.patch.0678e168f451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259584#discussion_r1905195325
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/sparrow-wifi/package.nix b/pkgs/by-name/sp/sparrow-wifi/package.nix
> @@ -0,0 +1,179 @@
> [...]
> +
> +    # add pkexec wrapper for desktop file
> +    substituteAll ${sparrow-wifi-pkexec} $out/bin/sparrow-wifi-pkexec
> +    chmod +x $out/bin/sparrow-wifi-pkexec
> +
> +    # add desktop file
> +    mkdir -p $out/share/applications
> +    substituteAll ${sparrow-wifi-desktop}/share/applications/sparrow-wifi.desktop $out/share/applications/sparrow-wifi.desktop

```suggestion
```
Use copyDesktopItems instead.
