From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.treeo: 0.4.0 -> 0.0.9
Date: Mon, 14 Feb 2022 20:54:52 +0000
Message-ID: <159933.rc806231273@nixpkgs.nixlore.dev>
In-Reply-To: <159933.rc805494847@nixpkgs.nixlore.dev>
References: <159933@nixpkgs.nixlore.dev> <159933.rc805494847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159933#discussion_r806231273
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/treeo/default.nix b/pkgs/development/python-modules/treeo/default.nix
> @@ -4,41 +4,41 @@
> [...]
>    nativeBuildInputs = [
>      poetry-core
>    ];
>  
>    # jax is not declared in the dependencies, but is necessary.
>    propagatedBuildInputs = [
>      jax
> +    jaxlib

Wait, isn't that the opposite of what we should be doing here? IIUC it was correct before the change (= `jaxlib` used only in `checkInputs` and not in `propagatedBuildInputs`).

@dotlambda please keep it the way it was before (= _not_ propagating `jaxlib` and explicitly passing it in `checkInputs`) as otherwise it forces the specific version of `jaxlib` onto the user, see the link above for details.
