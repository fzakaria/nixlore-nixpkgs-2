From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wfuzz: 2.4.2 -> 3.1.0
Date: Mon, 28 Dec 2020 15:13:32 +0000
Message-ID: <107789.rc549382240@nixpkgs.nixlore.dev>
In-Reply-To: <107789.patch.24ad2c84c824@nixpkgs.nixlore.dev>
References: <107789@nixpkgs.nixlore.dev> <107789.patch.24ad2c84c824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107789#discussion_r549382240
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wfuzz/default.nix b/pkgs/development/python-modules/wfuzz/default.nix
> @@ -8,38 +9,49 @@
> [...]
> +  ] ++ lib.optionals stdenv.hostPlatform.isWindows [
> +    colorama
>    ];
>  
> -  checkInputs = [ netaddr pytest ] ++ lib.optionals isPy27 [ mock ];
> +  checkInputs = [
> +    netaddr
> +    pytest

Can we use pytestCheckHook here?
