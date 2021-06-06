From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos test ref/02 normalise test driver nix expressions
Date: Sun, 06 Jun 2021 21:50:07 +0000
Message-ID: <125973.rc646192467@nixpkgs.nixlore.dev>
In-Reply-To: <125973.patch.3884ff70badc@nixpkgs.nixlore.dev>
References: <125973@nixpkgs.nixlore.dev> <125973.patch.3884ff70badc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125973#discussion_r646192467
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

It doesn't nothing, but it would be the correct way to do it. I think for this to work throughout the whole nix ecosystem, python would need patching to effectively receive this arg0 from `exec -a`.
