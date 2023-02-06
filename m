From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] borgmatic: expose backup frequency interval
Date: Mon, 06 Feb 2023 07:55:55 +0000
Message-ID: <208841.rc1097042798@nixpkgs.nixlore.dev>
In-Reply-To: <208841.patch.40faf5484639@nixpkgs.nixlore.dev>
References: <208841@nixpkgs.nixlore.dev> <208841.patch.40faf5484639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208841#discussion_r1097042798
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgmatic.nix b/nixos/modules/services/backup/borgmatic.nix
> @@ -10,6 +10,16 @@ in {
> [...]
>      enable = mkEnableOption (lib.mdDoc "borgmatic");
>  
> +    frequency = mkOption {
> +      default = "daily";
> +      type = types.str;
> +      description = lib.mdDoc ''
> +        Frequency at which borgmatic should be run. See
> +        https://man7.org/linux/man-pages/man7/systemd.time.7.html for

```suggestion
        {manpage}`systemd.time(7)` for
```
better to qualify it like this, that way we can auto-link to the systemd sources rather than a third party.
