From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meli: fix runtime error with libnotmuch5
Date: Wed, 25 Nov 2020 09:38:20 +0000
Message-ID: <104876.rc530231601@nixpkgs.nixlore.dev>
In-Reply-To: <104876.rc530224829@nixpkgs.nixlore.dev>
References: <104876@nixpkgs.nixlore.dev> <104876.rc530224829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104876#discussion_r530231601
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/meli/default.nix b/pkgs/applications/networking/mailreaders/meli/default.nix
> @@ -39,6 +40,8 @@ rustPlatform.buildRustPackage rec {
>      mkdir -p $out/share/man/man5
>      gzip < docs/meli.conf.5 > $out/share/man/man5/meli.conf.5.gz
>      gzip < docs/meli-themes.5 > $out/share/man/man5/meli-themes.5.gz
> +  '' + lib.optionalString withNotmuch ''
> +    wrapProgram $out/bin/meli --set LD_LIBRARY_PATH ${notmuch}/lib

Mh what do you mean with "won't do anything"? libnotmuch is just one of many backends. At startup it reads my config file where I configured to use the notmuch backend.
Tbh I don't know much about how Rust loads non-Rust libraries. I just saw that wrapper pattern quite frequently in Nixpkgs and derived from it that it may be our problem, not upstream's.
