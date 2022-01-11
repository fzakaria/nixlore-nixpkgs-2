From: "StephenWithPH" <StephenWithPH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GnuCash: refactor in support of enabling GSettings
Date: Tue, 11 Jan 2022 03:46:56 +0000
Message-ID: <152518.rc781738046@nixpkgs.nixlore.dev>
In-Reply-To: <152518.rc781142959@nixpkgs.nixlore.dev>
References: <152518@nixpkgs.nixlore.dev> <152518.rc781142959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152518#discussion_r781738046
X-GitHub-Login: StephenWithPH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gnucash/default.nix b/pkgs/applications/office/gnucash/default.nix
> @@ -1,106 +1,210 @@
> [...]
> +      export LD_LIBRARY_PATH="$PWD/lib:$PWD/lib/gnucash:$PWD/lib/gnucash/test:$PWD/lib/gnucash/test/future"
>    '';
> -  doCheck = true;
>  
> -  meta = {
> -    description = "Personal and small-business financial-accounting application";
> +  postInstall = ''
> +    rm $out/bin/gnc-fq-update     # remove GnuCash update utility

I think I would have to patch it out of https://github.com/Gnucash/gnucash/blob/4.9/gnucash/CMakeLists.txt . That file is... _daunting_. I followed the existing pattern of just `rm`ing it for fear of falling down a rathole:

https://github.com/NixOS/nixpkgs/blob/37b0c5d39a87a231886effbde814257182b5be0c/pkgs/applications/office/gnucash/default.nix#L59-L64
