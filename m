From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework androidenv package list generation
Date: Mon, 07 Dec 2020 08:41:49 +0000
Message-ID: <89775.rc537323095@nixpkgs.nixlore.dev>
In-Reply-To: <89775.patch.5b91d4ab6574@nixpkgs.nixlore.dev>
References: <89775@nixpkgs.nixlore.dev> <89775.patch.5b91d4ab6574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89775#discussion_r537323095
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/examples/shell.nix b/pkgs/development/mobile/androidenv/examples/shell.nix
> @@ -0,0 +1,107 @@
> +{
> +  pkgs ? import ../../../../.. {},
> +  pkgs_i686 ? import ../../../../.. { system = "i686-linux"; },

```suggestion
  # if you copy the example out of nixpkgs, 
  # you want to use this line instead of the next line:
  #pkgs ? import <nixpkgs> {},
  pkgs ? import ../../../../.. {},
  pkgs_i686 ? import pkgs.pkgsi686Linux { system = "i686-linux"; },
```
