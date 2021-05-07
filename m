From: "evalexpr" <evalexpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pycm: add two necessary dependencies
Date: Fri, 07 May 2021 17:58:48 +0000
Message-ID: <122062.rc628407063@nixpkgs.nixlore.dev>
In-Reply-To: <122062.patch.721eb02660f7@nixpkgs.nixlore.dev>
References: <122062@nixpkgs.nixlore.dev> <122062.patch.721eb02660f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122062#discussion_r628407063
X-GitHub-Login: evalexpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycm/default.nix b/pkgs/development/python-modules/pycm/default.nix
> @@ -20,6 +20,8 @@ buildPythonPackage rec {
>    '';
>  
>    checkInputs = [ pytest ];
> +
> +  buildInputs = [ matplotlib seaborn ];

Should these be propagated? these are technically runtime deps I suppose if you try to call `cm.plot()` without either of these libraries you'll get an error from pycm telling you to `pip install matplotlib`
