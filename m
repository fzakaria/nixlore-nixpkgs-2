From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxen: init at 9.1.3
Date: Wed, 14 Jul 2021 21:07:21 +0000
Message-ID: <129573.rc669954786@nixpkgs.nixlore.dev>
In-Reply-To: <129573.rc665785454@nixpkgs.nixlore.dev>
References: <129573@nixpkgs.nixlore.dev> <129573.rc665785454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129573#discussion_r669954786
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/unbound/default.nix b/pkgs/tools/networking/unbound/default.nix
> @@ -37,7 +37,8 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ makeWrapper ];
>  
> -  buildInputs = [ openssl nettle expat libevent ]
> +  propagatedBuildInputs = [ libevent ];

Aah right. I suspected that. In fact today I have no idea what was that change about... I prepared the change long before the PR for my own use and likely it's completely unrelated to oxen. I'll take it out!
