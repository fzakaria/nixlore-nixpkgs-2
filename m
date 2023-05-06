From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam beta client can't find gsettings schemas
Date: Sat, 06 May 2023 14:48:28 +0000
Message-ID: <230246.c1537157611@nixpkgs.nixlore.dev>
In-Reply-To: <230246@nixpkgs.nixlore.dev>
References: <230246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230246#issuecomment-1537157611
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Try setting it in the extraProfile attribute in steam.override like this
> 
> ```nix
> {
>   programs.steam = with pkgs; {
>     enable = true;
>     package = steam.override {
>       extraProfile = ''
>         export GSETTINGS_SCHEMA_DIR="${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}/glib-2.0/schemas/"
>       '';
>     };
>   };
> }
> ```

This works great! Tested with reboot.
