From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpipe: init at 1.7.3
Date: Mon, 16 Oct 2023 11:13:48 +0000
Message-ID: <259855.rc1360500153@nixpkgs.nixlore.dev>
In-Reply-To: <259855.patch.5b38e9fe1310@nixpkgs.nixlore.dev>
References: <259855@nixpkgs.nixlore.dev> <259855.patch.5b38e9fe1310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259855#discussion_r1360500153
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/xpipe/default.nix b/pkgs/applications/networking/xpipe/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    mkdir -p $out/opt/$pkg
> +    cp -r ./ $out/opt/$pkg
> +
> +    mkdir -p "$out/usr/bin"
> +    ln -s "$out/opt/$pkg/cli/bin/xpipe" "$out/usr/bin/$pkg"
> +
> +    mkdir -p "$out/usr/share/applications"
> +    cp -r "${desktopItem}/share/applications/" "$out/usr/share/"

There's a hook called `copyDesktopItems` that will handle installing the desktop item, as long as it is put into `desktopItems`

Note that you'll need to add it to the function up at the top, which is not included in the suggestion diff.

```suggestion
  desktopItems = [
    (makeDesktopItem {
      categories = [ "Network" ];
      comment = "The shell connection hub and remote file browser for your entire infrastructure";
      desktopName = "${displayname}";
      exec = "/opt/${pname}/cli/bin/xpipe open %U";
      genericName = "Shell connection hub";
      icon = "/opt/${pname}/logo.png";
      name = "${displayname}";
    })
  ];

  nativeBuildInputs = [ copyDesktopItems ];

  installPhase = ''
    runHook preInstall
    
    pkg="${pname}"
    mkdir -p $out/opt/$pkg
    cp -r ./ $out/opt/$pkg
    
    mkdir -p "$out/usr/bin"
    ln -s "$out/opt/$pkg/cli/bin/xpipe" "$out/usr/bin/$pkg"
``
