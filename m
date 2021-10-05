From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.MDP: reenable tests
Date: Tue, 05 Oct 2021 21:50:03 +0000
Message-ID: <140516.rc722732959@nixpkgs.nixlore.dev>
In-Reply-To: <140516.patch.30453bbf3095@nixpkgs.nixlore.dev>
References: <140516@nixpkgs.nixlore.dev> <140516.patch.30453bbf3095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140516#discussion_r722732959
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mdp/default.nix b/pkgs/development/python-modules/mdp/default.nix
> @@ -9,11 +15,27 @@ buildPythonPackage rec {
> [...]
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    pytest --seed 7710873 mdp
> +    pytest --seed 7710873 bimdp
> +
> +    runHook postCheck
> +  '';

Can we use pytestCheckHook instead?
