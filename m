From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos test ref/02 normalise test driver nix expressions
Date: Mon, 07 Jun 2021 14:10:47 +0000
Message-ID: <125973.rc646624595@nixpkgs.nixlore.dev>
In-Reply-To: <125973.rc646192467@nixpkgs.nixlore.dev>
References: <125973@nixpkgs.nixlore.dev> <125973.rc646192467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125973#discussion_r646624595
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
> @@ -53,24 +59,23 @@ rec {
> [...]
>            cp ${testDriverScript} $out/bin/nixos-test-driver
> +          # FIX: exec -a does not work for python shebangs
> +          substituteInPlace $out/bin/nixos-test-driver --subst-var name
>            chmod u+x $out/bin/nixos-test-driver
>            # TODO: copy user script part into this file (append)
>  
>            wrapProgram $out/bin/nixos-test-driver \
> +            --argv0 ${name} \

@tfc this is the rationale with regard to your sister comment.
