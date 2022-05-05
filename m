From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.ipywidgets: use pytestCheckHook and general cleanup
Date: Thu, 05 May 2022 07:02:47 +0000
Message-ID: <171624.rc865606193@nixpkgs.nixlore.dev>
In-Reply-To: <171624.patch.fbccf6ead2e0@nixpkgs.nixlore.dev>
References: <171624@nixpkgs.nixlore.dev> <171624.patch.fbccf6ead2e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171624#discussion_r865606193
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipywidgets/default.nix b/pkgs/development/python-modules/ipywidgets/default.nix
> @@ -1,48 +1,40 @@
> [...]
>  
> -  checkPhase = ''
> -    ${python.interpreter} -m unittest discover
> -  '';
> +  checkInputs = [ pytestCheckHook ];
>  
> -  meta = {
> +  meta = with lib; {

Please don't make these kind of changes. These are typically very personal. Others prefer using `with`, others not at all and want it removed from the language.
