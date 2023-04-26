From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mediawiki: make apache2 optional
Date: Wed, 26 Apr 2023 19:11:59 +0000
Message-ID: <227990.rc1178288799@nixpkgs.nixlore.dev>
In-Reply-To: <227990.patch.077e950f7a6b@nixpkgs.nixlore.dev>
References: <227990@nixpkgs.nixlore.dev> <227990.patch.077e950f7a6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227990#discussion_r1178288799
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mediawiki.nix b/nixos/tests/mediawiki.nix
> @@ -54,4 +54,15 @@ in
> [...]
> +  nohttpd = testLib.makeTest {
> +    name = "mediawiki-nohttpd";
> +    nodes.machine = {
> +      services.mediawiki.webserver = "none";
> +    };
> +    testScript = ''
> +      start_all()
> +      machine.wait_for_unit("phpfpm-mediawiki.service")

Would be good to put this behind a webserver to test if  we get a HTTP/200.
