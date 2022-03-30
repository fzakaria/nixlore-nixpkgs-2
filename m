From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.pytest-xdist: add hook to add flags
Date: Wed, 30 Mar 2022 23:29:39 +0000
Message-ID: <166486.rc839045792@nixpkgs.nixlore.dev>
In-Reply-To: <166486.patch.7653d282a04f@nixpkgs.nixlore.dev>
References: <166486@nixpkgs.nixlore.dev> <166486.patch.7653d282a04f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166486#discussion_r839045792
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-xdist/setup-hook.sh b/pkgs/development/python-modules/pytest-xdist/setup-hook.sh
> @@ -0,0 +1,6 @@
> +pytestXdistPhase() {
> +    pytestFlagsArray+=("-n$NIX_BUILD_CORES" "--forked" )
> +}
> +if [ -z "${dontUsePytestXdist-}" ] && [ -z "${pytestCheckPhase-}" ]; then

What is `[ -z "${pytestCheckPhase-}" ]` for?
