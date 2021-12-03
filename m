From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python39Packages.*: cleanups
Date: Fri, 03 Dec 2021 00:48:58 +0000
Message-ID: <140875.rc761572232@nixpkgs.nixlore.dev>
In-Reply-To: <140875.patch.6f9982c2d969@nixpkgs.nixlore.dev>
References: <140875@nixpkgs.nixlore.dev> <140875.patch.6f9982c2d969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140875#discussion_r761572232
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paste/default.nix b/pkgs/development/python-modules/paste/default.nix
> @@ -1,34 +1,42 @@
> [...]
>  
> -  propagatedBuildInputs = [ six ];
> +  postPatch = ''
> +    patchShebangs tests/cgiapp_data/
> +  '';
>  
> -  checkInputs = [ pytest-runner pytest ];
> +  # propagatedBuildInputs = [ six ];

What's up with that change? It has no explanation provided either in comments or in the commit description.

FYI this broke the build of a Python module I'm packaging (but haven't upstreamed), so I suspect it's problematic.
