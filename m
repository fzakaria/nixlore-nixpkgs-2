From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerd-font-patcher: init at 2.1.0
Date: Wed, 03 Nov 2021 15:45:24 +0000
Message-ID: <142695.rc742078206@nixpkgs.nixlore.dev>
In-Reply-To: <142695.rc735371020@nixpkgs.nixlore.dev>
References: <142695@nixpkgs.nixlore.dev> <142695.rc735371020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142695#discussion_r742078206
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nerd-font-patcher/default.nix b/pkgs/applications/misc/nerd-font-patcher/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  propagatedBuildInputs = with python3Packages; [ fontforge ];
> +
> +  format = "other";
> +
> +  patchPhase = ''
> +    sed -i font-patcher \
> +      -e 's,__dir__ + "/src,"'$out'/share/${pname},'

Substitung pname all over the place makes it harder to understand what is going on because you need to substitute the variable in your head. This is an anti pattern and for many people including me this makes it harder to know what is going on. 

Also the chance that the name of the program ever changes is very slim but that we change pname for organizational purposes is heigher which would break the package.
