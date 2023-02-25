From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubports-click: init at 22-02-2023
Date: Sat, 25 Feb 2023 10:15:03 +0000
Message-ID: <218182.rc1117898908@nixpkgs.nixlore.dev>
In-Reply-To: <218182.patch.e9c3f417dd0f@nixpkgs.nixlore.dev>
References: <218182@nixpkgs.nixlore.dev> <218182.patch.e9c3f417dd0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218182#discussion_r1117898908
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/click/default.nix b/pkgs/development/tools/click/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +
> +
> +  meta = {
> +    description = "A tool to build click packages. Mainly used for Ubuntu Touch.";
> +    homepage = "https://gitlab.com/ubports/development/core/click";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ ilyakooo0 ];
> +  };

Missing `meta.platform`: https://nixos.org/manual/nixpkgs/stable/#var-meta-platforms

> The list of Nix platform types on which the package is supported. Hydra builds packages according to the platform specified. If no platform is specified, the package does not have prebuilt binaries.

```suggestion
    platforms = lib.platforms.linux;
  };
```
