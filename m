From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onlykey: init at 5.3.3
Date: Thu, 19 Aug 2021 19:40:30 +0000
Message-ID: <134838.rc692430065@nixpkgs.nixlore.dev>
In-Reply-To: <134838.patch.7c27d012ae4d@nixpkgs.nixlore.dev>
References: <134838@nixpkgs.nixlore.dev> <134838.patch.7c27d012ae4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134838#discussion_r692430065
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/onlykey/default.nix b/pkgs/tools/security/onlykey/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  '';
> +
> +  desktop = makeDesktopItem {
> +    name = "${onlykey.packageName}";
> +    exec = script;
> +    icon = "${onlykey}/lib/node_modules/${onlykey.packageName}/resources/onlykey_logo_128.png";
> +    desktopName = "${onlykey.packageName}";
> +    genericName = "${onlykey.packageName}";

```suggestion
    name = onlykey.packageName;
    exec = script;
    icon = "${onlykey}/lib/node_modules/${onlykey.packageName}/resources/onlykey_logo_128.png";
    desktopName = onlykey.packageName;
    genericName = onlykey.packageName;
```
