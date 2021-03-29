From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyspread: fix build and simplify expression
Date: Mon, 29 Mar 2021 04:20:55 +0000
Message-ID: <117906.rc603006145@nixpkgs.nixlore.dev>
In-Reply-To: <117906.rc602926584@nixpkgs.nixlore.dev>
References: <117906@nixpkgs.nixlore.dev> <117906.rc602926584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117906#discussion_r603006145
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/pyspread/default.nix b/pkgs/applications/office/pyspread/default.nix
> @@ -1,42 +1,46 @@
> [...]
> +    wrapQtAppsHook
> +  ];
> +
> +  buildInputs = [
> +    qtsvg
> +  ];
> +
> +  propagatedBuildInputs = with python3.pkgs; [

> > If you do not declare them explicitly they cannot be easily overwritten.
> 
> It's the exact opposite: You should override `python3` to override a python package. So `python3` should be the only argument.

But Python is not what the programs wait, but Python libraries.
