From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/vmware-host: init at 16.2.3
Date: Mon, 02 May 2022 23:32:08 +0000
Message-ID: <169966.rc863258403@nixpkgs.nixlore.dev>
In-Reply-To: <169966.patch.3e8e52bb91d0@nixpkgs.nixlore.dev>
References: <169966@nixpkgs.nixlore.dev> <169966.patch.3e8e52bb91d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169966#discussion_r863258403
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/vmware-host.nix b/nixos/modules/virtualisation/vmware-host.nix
> @@ -0,0 +1,160 @@
> [...]
> +      extraPackages = mkOption {
> +        type = with types; listOf package;
> +        default = with pkgs; [ ];
> +        defaultText = literalExpression ''
> +          with pkgs; [ ]
> +        '';
> +        description = "Extra packages to be used with VMWare host.";
> +        example = "pkgs.ntfs3g";

```suggestion
        default = [];
        description = "Extra packages to be used with VMWare host.";
        example = "with pkgs; [ ntfs3g ]";
```

You can leave the default as an empty list and remove the default text. Also, the example provided would be incorrect as it is not a list of packages, so that would also fix it.
