From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-static-sites-client: init at 1.0.021731
Date: Fri, 02 Dec 2022 19:45:27 +0000
Message-ID: <204145.rc1038473354@nixpkgs.nixlore.dev>
In-Reply-To: <204145.patch.8909db923f2b@nixpkgs.nixlore.dev>
References: <204145@nixpkgs.nixlore.dev> <204145.patch.8909db923f2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204145#discussion_r1038473354
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/azure-static-sites-client/default.nix b/pkgs/development/tools/azure-static-sites-client/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +    runHook preInstall
> +
> +    install --mode 755 "$src" -D "$out/bin/${pname}"
> +
> +    declare icu_major_v="${with lib; head (splitVersion (getVersion icu.name))}"
> +    for icu_lib in 'icui18n' 'icuuc' 'icudata'; do
> +      patchelf --add-needed "lib''${icu_lib}.so.$icu_major_v" "$out/bin/${pname}"
> +    done

```suggestion
    for icu_lib in 'icui18n' 'icuuc' 'icudata'; do
      patchelf --add-needed "lib''${icu_lib}.so.${with lib; head (splitVersion (getVersion icu.name))}" "$out/bin/${pname}"
    done
```
if we already have a nix variable we should not convert it into a bash one. If the line is to long or complex we can move it in to a let in.
