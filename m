From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeek: 4.2.2 -> 5.1.2
Date: Thu, 05 Jan 2023 09:35:45 +0000
Message-ID: <180653.rc1062275745@nixpkgs.nixlore.dev>
In-Reply-To: <180653.rc1061759539@nixpkgs.nixlore.dev>
References: <180653@nixpkgs.nixlore.dev> <180653.rc1061759539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180653#discussion_r1062275745
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ids/zeek/default.nix b/pkgs/applications/networking/ids/zeek/default.nix
> @@ -16,28 +19,37 @@
> [...]
>    nativeBuildInputs = [
>      bison
>      cmake
>      file
>      flex
>    ];
>  
> +  broker = callPackage ./broker { };

This is exposed on purpose. It is used to build the zeek python package. Any other tools that want to interface with zeek would also do that via broker.
