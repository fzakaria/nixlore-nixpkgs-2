From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rstudio-server: Initial commit for rstudio-server and associated wrapper
Date: Tue, 11 Jan 2022 05:06:31 +0000
Message-ID: <95831.rc781761045@nixpkgs.nixlore.dev>
In-Reply-To: <95831.patch.fd51177e5c91@nixpkgs.nixlore.dev>
References: <95831@nixpkgs.nixlore.dev> <95831.patch.fd51177e5c91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95831#discussion_r781761045
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
> @@ -61,149 +65,165 @@ let
> [...]
> +  } // lib.optionalAttrs (!server) {
> +    qtWrapperArgs = [
> +      "--suffix PATH : ${lib.makeBinPath [ gnumake ]}"
> +    ];
> +
> +    desktopItems = [
> +      (makeDesktopItem {
> +        name = "${pname}";

```suggestion
        name = pname;
```
