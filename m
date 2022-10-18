From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-discord: 1.0.0 -> 3.1.0
Date: Tue, 18 Oct 2022 14:02:04 +0000
Message-ID: <186316.c1282450133@nixpkgs.nixlore.dev>
In-Reply-To: <186316@nixpkgs.nixlore.dev>
References: <186316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186316#issuecomment-1282450133
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting Winter (2022-10-18 15:09:26)
> @winterqt requested changes on this pull request.
> >    nodeSources = runCommand "node-sources" {} ''
>      tar --no-same-owner --no-same-permissions -xf ${nodejs.src}
>      mv node-* $out
>    '';
> 
> Prefer `srcOnly nodejs` here.

Replaced. That's indeed nicer :+1:

> > +      # Building this native Rust dependency requires the `napi` tool from
> +      # `napi-rs`, which isn't available in nixpkgs at the time of writing.
> +      # Because appservice-discord does not really make use of this library
> +      # anyway, we can snip it off to neutralise loading errors.
> 
> This isn't true any more -- do you think it's worth copying the
> library, or no (since it's not used)?

`pkgs.matrix-sdk-crypto-nodejs` does not seem to build anymore on master
as of today. I propose that we include this lib later when it will be
actually needed by this bridge and fixed.
