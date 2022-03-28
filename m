From: "hamburger1984" <hamburger1984@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nushell: 0.44.0 -> 0.60.0
Date: Mon, 28 Mar 2022 08:33:20 +0000
Message-ID: <165473.rc836178996@nixpkgs.nixlore.dev>
In-Reply-To: <165473.rc835845086@nixpkgs.nixlore.dev>
References: <165473@nixpkgs.nixlore.dev> <165473.rc835845086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165473#discussion_r836178996
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/default.nix b/pkgs/shells/nushell/default.nix
> @@ -1,3 +1,9 @@
> +with import <nixpkgs> {
> +  overlays = [
> +    (import (fetchTarball "https://github.com/oxalica/rust-overlay/archive/master.tar.gz"))
> +  ];
> +};

I just removed that overlay part and locally tested the change based on staging (which contains a more recent cargo). It works fine. Now all we have to do is wait until 1.59 hits master (as already suggested above) :-)

If you want to see for yourself, have a look here: https://github.com/hamburger1984/nixpkgs/tree/nushell-0.60-staging
