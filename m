From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.idea-ultimate: add zlib fhs
Date: Fri, 22 Jan 2021 17:52:53 +0000
Message-ID: <93832.rc562803077@nixpkgs.nixlore.dev>
In-Reply-To: <93832.patch.869676e3c99d@nixpkgs.nixlore.dev>
References: <93832@nixpkgs.nixlore.dev> <93832.patch.869676e3c99d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93832#discussion_r562803077
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/common.nix b/pkgs/applications/editors/jetbrains/common.nix
> @@ -1,14 +1,20 @@
> [...]
>  let loName = toLower product;
>      hiName = toUpper product;
>      execName = concatStringsSep "-" (init (splitString "-" name));
> +    wrap = if (fhs != null) then (buildFHSUserEnv {
> +      name = "${loName}-fhs";
> +      targetPkgs = pkgs: fhs;
> +      runScript = ''/bin/sh'';
> +    }) else null;

```suggestion
    wrap = lib.optional (fhs != null) (buildFHSUserEnv {
      name = "${loName}-fhs";
      targetPkgs = pkgs: fhs;
      runScript = ''/bin/sh'';
    });
```

Did not check if this works but it is nicer instead of if else.
