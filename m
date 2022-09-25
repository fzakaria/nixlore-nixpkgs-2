From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Plasma 5.26.0, KDE Frameworks 5.99
Date: Sun, 25 Sep 2022 14:20:52 +0000
Message-ID: <191357.rc979413625@nixpkgs.nixlore.dev>
In-Reply-To: <191357.patch.13961bf28e4e@nixpkgs.nixlore.dev>
References: <191357@nixpkgs.nixlore.dev> <191357.patch.13961bf28e4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191357#discussion_r979413625
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/plasma-workspace/default.nix b/pkgs/desktops/plasma-5/plasma-workspace/default.nix
> @@ -60,6 +61,9 @@ mkDerivation {
>        --replace 'ecm_query_qt(QtBinariesDir QT_INSTALL_BINS)' 'set(QtBinariesDir "${lib.getBin qttools}/bin")'
>    '';
>  
> +  preFixup = "rm $out/bin/kcminit_startup";
> +  postFixup = "ln -s $out/bin/kcminit $out/bin/kcminit_startup";

```suggestion
  preFixup = "
    rm $out/bin/kcminit_startup
  ";
  postFixup = "
    ln -s $out/bin/kcminit $out/bin/kcminit_startup
  ";
```
Those should always be multiline strings and please add a short comment why we do this.
