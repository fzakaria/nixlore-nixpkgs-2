From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zitadel: init at 2.37.2; nixos/zitadel: init
Date: Sun, 17 Sep 2023 02:15:15 +0000
Message-ID: <254896.rc1328032223@nixpkgs.nixlore.dev>
In-Reply-To: <254896.patch.d42213db1393@nixpkgs.nixlore.dev>
References: <254896@nixpkgs.nixlore.dev> <254896.patch.d42213db1393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254896#discussion_r1328032223
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/zitadel.nix b/nixos/modules/services/web-apps/zitadel.nix
> @@ -0,0 +1,223 @@
> [...]
> +
> +  settingsFormat = pkgs.formats.yaml { };
> +in {
> +  options.services.zitadel =
> +    let inherit (lib) mdDoc mkEnableOption mkOption mkPackageOptionMD types;
> +    in {
> +      enable = mkEnableOption
> +        (mdDoc "ZITADEL, a user and identity access management platform.");

I believe the `mdDoc` is no longer necessary.  Based on my cursory understanding it was only added as a transitional function and now it's just a synonym for `id`.

```suggestion
    let inherit (lib) mkEnableOption mkOption mkPackageOptionMD types;
    in {
      enable = mkEnableOption
        "ZITADEL, a user and identity access management platform.";
```

Same comment for all of the other `md` utilities (like `mkPackageOptionMD`, which you can now replace with `mkPackageOption`)
