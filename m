From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.ipywidgets: use pytestCheckHook and general cleanup
Date: Thu, 05 May 2022 19:06:26 +0000
Message-ID: <171624.rc866228576@nixpkgs.nixlore.dev>
In-Reply-To: <171624.rc865606193@nixpkgs.nixlore.dev>
References: <171624@nixpkgs.nixlore.dev> <171624.rc865606193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171624#discussion_r866228576
X-GitHub-Login: samuela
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

Ah gotcha, I presumed that it would be ok based on the current usage of `with` here:
https://github.com/NixOS/nixpkgs/blob/541669b9b348181c846a20869590495a37ac8445/pkgs/development/python-modules/ipywidgets/default.nix#L46

As requested I've gone ahead and reverted this change in https://github.com/NixOS/nixpkgs/pull/171624/commits/fbccf6ead2e02e188daaa5a52bc98da4dc7679ea.
