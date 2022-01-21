From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdat2img: init at unstable-2021-11-9
Date: Fri, 21 Jan 2022 10:07:37 +0000
Message-ID: <145206.rc789524313@nixpkgs.nixlore.dev>
In-Reply-To: <145206.rc784143322@nixpkgs.nixlore.dev>
References: <145206@nixpkgs.nixlore.dev> <145206.rc784143322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145206#discussion_r789524313
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/sdat2img/default.nix b/pkgs/tools/filesystems/sdat2img/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    sha256 = "sha256-NCbf9H0hoJgeDtP6cQY0H280BQqgKXv3ConZ87QixVY=";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  buildCommand = ''
> +    install -D $src/sdat2img.py $out/bin/sdat2img
> +    wrapProgram $out/bin/sdat2img --prefix PATH : ${lib.makeBinPath [ python3 ]}

it does not get fixed automatically sadly :-(
not sure why..
