From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlterm: Add support for many build configuration variables
Date: Sun, 23 Apr 2023 02:35:04 +0000
Message-ID: <226218.rc1174495448@nixpkgs.nixlore.dev>
In-Reply-To: <226218.rc1170382503@nixpkgs.nixlore.dev>
References: <226218@nixpkgs.nixlore.dev> <226218.rc1170382503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226218#discussion_r1174495448
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2571,8 +2571,9 @@ with pkgs;
>  
>    microcom = callPackage ../applications/terminal-emulators/microcom { };
>  
> -  mlterm = darwin.apple_sdk_11_0.callPackage ../applications/terminal-emulators/mlterm {
> -    inherit (darwin.apple_sdk_11_0.frameworks) Cocoa;
> +  mlterm = callPackage ../applications/terminal-emulators/mlterm { };

In other words, a dreaded magic that ~~we~~ I think is too dirty. 
The typical case of [https://stackoverflow.com/a/778275](temporary-my-ass).

More about it at https://github.com/NixOS/nixpkgs/issues/204303
