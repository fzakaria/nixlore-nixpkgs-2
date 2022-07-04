From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] em100: init at unstable-2022-05-02-86631c9
Date: Mon, 04 Jul 2022 02:37:37 +0000
Message-ID: <178213.rc912586505@nixpkgs.nixlore.dev>
In-Reply-To: <178213.rc912426995@nixpkgs.nixlore.dev>
References: <178213@nixpkgs.nixlore.dev> <178213.rc912426995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178213#discussion_r912586505
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/em100/default.nix b/pkgs/misc/drivers/em100/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +      - Terminal mode, allowing the SoC to send messages
> +      - Output a trace of SPI commands issued by the SoC
> +      - Reading / writing em100 firmware (dangerous as it can brick your em100)
> +
> +      [1] https://www.dediprog.com/product/EM100Pro-G2
> +      '';
> +    license = licenses.gpl2Plus;
> +    sourceProvenance = [ ];

`sourceProvenance=[]`, `sourceProvenance=[lib.sourceTypes.fromSource]`, and `sourceProvenance` being missing [all mean the same thing](https://github.com/NixOS/nixpkgs/blob/ef3fe254f3c59455386bc92fe84164f9679b92b1/doc/stdenv/meta.chapter.md?plain=1#L257).

Yeah, I think that's weird.

I updated the commit to use the more-explicit form `sourceProvenance=[lib.sourceTypes.fromSource]`.
