From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python{2,3}Package.apprise: fix missing dependencies
Date: Wed, 14 Oct 2020 00:24:54 +0000
Message-ID: <100446.rc504331283@nixpkgs.nixlore.dev>
In-Reply-To: <100446.patch.7dd73b3a4f05@nixpkgs.nixlore.dev>
References: <100446@nixpkgs.nixlore.dev> <100446.patch.7dd73b3a4f05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100446#discussion_r504331283
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apprise/default.nix b/pkgs/development/python-modules/apprise/default.nix
> @@ -15,7 +15,7 @@ buildPythonPackage rec {
>    nativeBuildInputs = [ Babel ];
>  
>    propagatedBuildInputs = [
> -    requests requests_oauthlib six click markdown pyyaml
> +    requests requests_oauthlib six click markdown pyyaml gntp sleekxmpp
>    ];

the two new dependencies are only needed for testing https://github.com/caronc/apprise/blob/f6ce71c65d0c5abfa470978cd719d29e69b497ea/setup.py#L109

please put them in `checkInputs`
