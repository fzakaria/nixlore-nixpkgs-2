From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.ipywidgets: use pytestCheckHook and general cleanup
Date: Thu, 05 May 2022 19:35:15 +0000
Message-ID: <171624.rc866250032@nixpkgs.nixlore.dev>
In-Reply-To: <171624.rc865606193@nixpkgs.nixlore.dev>
References: <171624@nixpkgs.nixlore.dev> <171624.rc865606193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171624#discussion_r866250032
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

It's OK to write it like this, the change is however not needed. You might make this change, and then the next contributor changes it to another style/preference, resulting in unnecessary code churn.
