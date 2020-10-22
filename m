From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sourcetrail: 2019.3.46 -> 2020.2.43
Date: Thu, 22 Oct 2020 01:07:29 +0000
Message-ID: <95530.rc509821002@nixpkgs.nixlore.dev>
In-Reply-To: <95530.rc509640775@nixpkgs.nixlore.dev>
References: <95530@nixpkgs.nixlore.dev> <95530.rc509640775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95530#discussion_r509821002
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sourcetrail/python.nix b/pkgs/development/tools/sourcetrail/python.nix
> @@ -0,0 +1,63 @@
> [...]
> +    popd
> +  '';
> +
> +  installPhase = ''
> +    shopt -s extglob
> +    mkdir -p $out/{bin,libexec}
> +
> +    cp !(run).py $out/libexec

That matches every python script except `run.py`. It works because I've enabled extended globbing in L42. https://www.gnu.org/savannah-checkouts/gnu/bash/manual/bash.html#Pattern-Matching
