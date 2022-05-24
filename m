From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative user profile pictures
Date: Tue, 24 May 2022 09:00:47 +0000
Message-ID: <163080.c1135601735@nixpkgs.nixlore.dev>
In-Reply-To: <163080@nixpkgs.nixlore.dev>
References: <163080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163080#issuecomment-1135601735
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like:
```
      boot.postBootCommands = let
        gdm_user_conf = ''
          [User]
          Session=
          XSession=
          Icon=${./path/to/your/icon}
          SystemAccount=false
        '';
      in ''
        echo '${gdm_user_conf}' > /var/lib/AccountsService/users/USERNAME_HERE
      '';
```
works for me, even if it may be a bit hacky.
Maybe it could be cleaned into a NixOS option like
```
services.xserver.displayManager.gdm.user_icons = {
   name0 = ./path/to/icon0;
   name1 = ./path/to/icon1;
};
```
