From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gdk-pixbuf: multiple module files
Date: Fri, 03 Jun 2022 23:42:25 +0000
Message-ID: <153275.rc889414511@nixpkgs.nixlore.dev>
In-Reply-To: <153275.rc882109983@nixpkgs.nixlore.dev>
References: <153275@nixpkgs.nixlore.dev> <153275.rc882109983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153275#discussion_r889414511
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdk-pixbuf/setup-hook.sh b/pkgs/development/libraries/gdk-pixbuf/setup-hook.sh
> @@ -1,17 +0,0 @@
> -findGdkPixbufLoaders() {

I can imagine some use cases for wanting specific order but they probably be rare so I would not bother with that. People can always juggle with the variable contents if they need it.

Though I am split on having a separate attribute vs. using `buildInputs`. On one hand, separate attribute offers a finer control and the behaviour is more clear by the fact of being explicit. On the other hand all other wrappers just pick stuff up from inputs so not doing that for loaders might be confusing (largely mitigated by docs?) and deciding where to put each dependency might be confusing as well. :woman_shrugging:
