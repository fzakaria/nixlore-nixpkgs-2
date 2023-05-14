From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pretalx: init at 2.3.2
Date: Sun, 14 May 2023 11:04:32 +0000
Message-ID: <231684.rc1193124330@nixpkgs.nixlore.dev>
In-Reply-To: <231684.patch.eebf10f83d2c@nixpkgs.nixlore.dev>
References: <231684@nixpkgs.nixlore.dev> <231684.patch.eebf10f83d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231684#discussion_r1193124330
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pretalx.nix b/nixos/modules/services/web-apps/pretalx.nix
> @@ -0,0 +1,366 @@
> [...]
> +    package = mkPackageOptionMD pkgs "pretalx" {};
> +
> +    gunicorn.extraArgs = mkOption {
> +      type = listOf str;
> +      default = [
> +        "--name" "pretalx"
> +      ];
> +      defaultText = literalExpression ''[ "--name", "pretalx" ]'';

```suggestion
```
or
```suggestion
      defaultText = literalExpression ''[ "--name" "pretalx" ]'';
```
though preferrably remove since it'll be formatted from `default` anyway. same for `extraArgs`
