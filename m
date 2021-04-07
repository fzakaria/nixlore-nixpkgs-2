From: "mucaho" <mucaho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protege: init at 5.5.0
Date: Wed, 07 Apr 2021 00:14:14 +0000
Message-ID: <97365.rc608257135@nixpkgs.nixlore.dev>
In-Reply-To: <97365.rc606701783@nixpkgs.nixlore.dev>
References: <97365@nixpkgs.nixlore.dev> <97365.rc606701783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97365#discussion_r608257135
X-GitHub-Login: mucaho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/protege/default.nix b/pkgs/applications/science/logic/protege/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  # makeWrapper flags adapted from protege's run.sh script (see extracted sources)
> +  installPhase = ''
> +    mkdir -p $out/src
> +    mv * $out/src
> +
> +    mkdir -p $out/bin
> +    makeWrapper ${jre}/bin/java $out/bin/${pname} \

Thanks @mgttlinger, I've adapted your solution with a few modifications and seems to work great!
