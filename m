From: "jfroche" <jfroche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python{2,3}Package.apprise: fix missing dependencies
Date: Wed, 14 Oct 2020 00:43:37 +0000
Message-ID: <100446.rc504336256@nixpkgs.nixlore.dev>
In-Reply-To: <100446.rc504331283@nixpkgs.nixlore.dev>
References: <100446@nixpkgs.nixlore.dev> <100446.rc504331283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100446#discussion_r504336256
X-GitHub-Login: jfroche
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

not so sure that they are only used in tests: https://github.com/caronc/apprise/blob/v0.8.7/apprise/plugins/NotifyXMPP/SleekXmppAdapter.py
https://github.com/caronc/apprise/blob/v0.8.7/apprise/plugins/NotifyGrowl.py#L37
