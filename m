From: "twitchyliquid64" <twitchyliquid64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlr-protocols: init at unstable-2021-11-01
Date: Thu, 25 Nov 2021 19:49:37 +0000
Message-ID: <147296.rc757105213@nixpkgs.nixlore.dev>
In-Reply-To: <147296.rc756952508@nixpkgs.nixlore.dev>
References: <147296@nixpkgs.nixlore.dev> <147296.rc756952508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147296#discussion_r757105213
X-GitHub-Login: twitchyliquid64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wlroots/protocols.nix b/pkgs/development/libraries/wlroots/protocols.nix
> @@ -0,0 +1,38 @@
> [...]
> +    rev = "${rev}";
> +    sha256 = "1vw8b10d1pwsj6f4sr3imvwsy55d3435sp068sj4hdszkxc6axsr";
> +  };
> +
> +  depsBuildBuild = [ pkg-config ];
> +  nativeBuildInputs = [ wayland-scanner ];
> +
> +  installPhase = ''

I tried for a while but also gave up - the important thing is the XML. I can try again but no guarantees? It looks like the protocols are pretty static (albeit still marked unstable) so i dont think this repo will get much attention going forward.

The only reason its necessary is for some wlr specific stuff, particularly around efficiently handling output buffers (needed for wl-mirror)
