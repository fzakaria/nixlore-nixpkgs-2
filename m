From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] touchegg: 1.1.1 -> 2.0.8
Date: Mon, 15 Mar 2021 12:44:58 +0000
Message-ID: <116393.rc594302520@nixpkgs.nixlore.dev>
In-Reply-To: <116393.patch.fc1f539222bb@nixpkgs.nixlore.dev>
References: <116393@nixpkgs.nixlore.dev> <116393.patch.fc1f539222bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116393#discussion_r594302520
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/touchegg/default.nix b/pkgs/tools/inputmethods/touchegg/default.nix
> @@ -1,26 +1,40 @@
> [...]
> +  meta = with lib; {
>      homepage = "https://github.com/JoseExposito/touchegg";
> -    description = "Macro binding for touch surfaces";
> -    license = lib.licenses.gpl2;
> -    platforms = lib.platforms.linux;
> +    description = "Linux multi-touch gesture recognizer";
> +    license = licenses.gpl3;
> +    platforms = stdenv.lib.platforms.linux;

```suggestion
    platforms = platforms.linux;
```

stdenv.lib makes ofborg fail.
