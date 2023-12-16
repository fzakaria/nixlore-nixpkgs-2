From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lomiri.lomiri-ui-extras: init at 0.6.2
Date: Sat, 16 Dec 2023 16:16:46 +0000
Message-ID: <247101.rc1428851695@nixpkgs.nixlore.dev>
In-Reply-To: <247101.patch.50de886ca96b@nixpkgs.nixlore.dev>
References: <247101@nixpkgs.nixlore.dev> <247101.patch.50de886ca96b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247101#discussion_r1428851695
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/qml/lomiri-ui-extras/default.nix b/pkgs/desktops/lomiri/qml/lomiri-ui-extras/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +  checkInputs = [
> +    lomiri-ui-toolkit
> +  ];
> +
> +  dontWrapQtApps = true;
> +
> +  cmakeFlags = [
> +    "-DENABLE_TESTS=${lib.boolToString finalAttrs.doCheck}"

```suggestion
    "-DENABLE_TESTS=${lib.boolToString finalAttrs.finalPackage.doCheck}"
```
