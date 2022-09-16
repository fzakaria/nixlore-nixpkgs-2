From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudflare-warp: init
Date: Fri, 16 Sep 2022 13:22:42 +0000
Message-ID: <168092.rc973019678@nixpkgs.nixlore.dev>
In-Reply-To: <168092@nixpkgs.nixlore.dev>
References: <168092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168092#discussion_r973019678
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/cloudflare-warp/default.nix b/pkgs/tools/networking/cloudflare-warp/default.nix
> @@ -1,24 +1,30 @@
> [...]
>  
>    nativeBuildInputs = [
>      dpkg
>      autoPatchelfHook
> +    makeWrapper
>    ];
>  
>    buildInputs = [ dbus ];

Maybe add a desktop file too, since a scheme handler is what it seems to use for team enrollment:

```suggestion
  desktopItems = [
    (makeDesktopItem {
      name = "warp-cli";
      desktopName = "Cloudflare Zero Trust CLI";
      categories = [ "Utility" "Security" "ConsoleOnly" ];
      noDisplay = true;
      mimeTypes = [ "x-scheme-handler/com.cloudflare.warp" ];
      exec = "${pname} teams-enroll-token %u";
      startupNotify = false;
      terminal = true;
    })
  ];
```

Also add `copyDesktopItems` to `nativeBuildInputs`.
