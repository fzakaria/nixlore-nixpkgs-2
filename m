From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add dataFolder option to vaultwarden service
Date: Mon, 14 Feb 2022 20:09:34 +0000
Message-ID: <159973.rc806200202@nixpkgs.nixlore.dev>
In-Reply-To: <159973.patch.b82509901ae5@nixpkgs.nixlore.dev>
References: <159973@nixpkgs.nixlore.dev> <159973.patch.b82509901ae5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159973#discussion_r806200202
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
> @@ -86,6 +86,14 @@ in {
> [...]
>      };
>  
> +    dataFolder = mkOption {
> +      type = str;
> +      default = "/var/lib/bitwarden_rs";
> +      description = ''
> +        The directory under which vaultwarden save it's data.
> +      '';

```suggestion
      description = ''
        The directory under which vaultwarden save its data.

        <note><para>
          If left as the default value this directory will automatically be created before
          the vaultwarden server starts, otherwise the sysadmin is responsible
          for ensuring the directory exists with appropriate ownership and permissions.
        </para></note>
      '';
```
