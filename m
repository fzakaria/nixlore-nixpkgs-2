From: "seberm" <seberm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whoogle-search: create new package
Date: Mon, 23 May 2022 10:59:29 +0000
Message-ID: <167249.rc879319371@nixpkgs.nixlore.dev>
In-Reply-To: <167249.rc878073405@nixpkgs.nixlore.dev>
References: <167249@nixpkgs.nixlore.dev> <167249.rc878073405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167249#discussion_r879319371
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/whoogle-search/default.nix b/pkgs/applications/networking/whoogle-search/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    ln -s /var/lib/whoogle-search/static $out/${python3.sitePackages}/app/static
> +  '';
> +
> +  postPatch = ''
> +    # Remove the version pinning
> +    sed -i 's/[><=]=[0-9.]*//' requirements.txt
> +
> +    # Remove dev packages and packages installed by dependencies

Hello @SuperSandro2000 ,
The whoogle should not break because all the necessary requirements from whoogle's [`setup.py`](https://github.com/benbusby/whoogle-search/blob/main/setup.cfg#L19=) file are specified in `propagatedBuildInputs`.

So, maybe we could remove/skip the installation from the `requirements.txt` file completely and keep the dependencies only in `propagatedBuildInputs` section. What do you think?

Or I can re-add all the subdependencies from `requirements.txt` and just remove the dev packages.
