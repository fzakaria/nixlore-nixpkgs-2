From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colobot: init at 0.1.12-alpha
Date: Sat, 07 Nov 2020 19:24:30 +0000
Message-ID: <103077.rc519209438@nixpkgs.nixlore.dev>
In-Reply-To: <103077.rc519209294@nixpkgs.nixlore.dev>
References: <103077@nixpkgs.nixlore.dev> <103077.rc519209294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103077#discussion_r519209438
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -186,6 +186,10 @@ in
>  
>    corgi = callPackage ../development/tools/corgi { };
>  
> +  colobot = callPackage ../games/colobot {};
> +
> +  colobot-data = callPackage ../games/colobot/data.nix {};

could just do something like:
```
let
  colobot-data = callPackage ./data.nix { };
in
...
```
from default.nix
