From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zcfan: init at 1.2.1
Date: Wed, 06 Sep 2023 22:03:30 +0000
Message-ID: <253579.rc1317877218@nixpkgs.nixlore.dev>
In-Reply-To: <253579.rc1317270397@nixpkgs.nixlore.dev>
References: <253579@nixpkgs.nixlore.dev> <253579.rc1317270397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253579#discussion_r1317877218
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/zcfan/default.nix b/pkgs/tools/system/zcfan/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +      --replace "/usr/local" $out
> +  '';
> +
> +  buildPhase = ''
> +    make DESTDIR=$out install
> +  '';
> +
> +  installCheckPhase = ''

First time I had tried relying on the inbuilt cmake hook I wasn't able to get an output however after coming back to it it now suddenly wants to work fine. 

Removed the build phase in https://github.com/NixOS/nixpkgs/pull/253579/commits/6409b451bc38bfe3ed3f313308d62b35d35e59d2
