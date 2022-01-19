From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: passthrough CHROME_WRAPPER environment variable
Date: Wed, 19 Jan 2022 19:34:45 +0000
Message-ID: <155430.rc788075973@nixpkgs.nixlore.dev>
In-Reply-To: <155430.patch.4ec7d05099f6@nixpkgs.nixlore.dev>
References: <155430@nixpkgs.nixlore.dev> <155430.patch.4ec7d05099f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155430#discussion_r788075973
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/google-chrome/default.nix b/pkgs/applications/networking/browsers/google-chrome/default.nix
> @@ -150,6 +152,7 @@ in stdenv.mkDerivation {
>        --prefix LD_LIBRARY_PATH : "$rpath" \
>        --prefix PATH            : "$binpath" \
>        --prefix XDG_DATA_DIRS   : "$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH" \
> +      --set CHROME_WRAPPER  "$exe" \

```suggestion
      --set CHROME_WRAPPER  "google-chrome-$dist" \
```
