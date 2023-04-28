From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mediawiki: make apache2 optional
Date: Fri, 28 Apr 2023 21:07:54 +0000
Message-ID: <227990.rc1180820481@nixpkgs.nixlore.dev>
In-Reply-To: <227990.rc1178288799@nixpkgs.nixlore.dev>
References: <227990@nixpkgs.nixlore.dev> <227990.rc1178288799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227990#discussion_r1180820481
X-GitHub-Login: Mic92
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

I tested the fastcgi socket instead.
