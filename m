From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feat: add aspect-cli 5.5.4 derivation
Date: Sun, 27 Aug 2023 15:04:08 +0000
Message-ID: <251557.rc1306680039@nixpkgs.nixlore.dev>
In-Reply-To: <251557.rc1306598703@nixpkgs.nixlore.dev>
References: <251557@nixpkgs.nixlore.dev> <251557.rc1306598703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251557#discussion_r1306680039
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/aspect-cli/default.nix b/pkgs/development/tools/aspect-cli/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  version = "5.5.4";
> +
> +  src = fetchurl {
> +    inherit sha256;
> +    url = "https://github.com/aspect-build/aspect-cli/releases/download/${version}/aspect-${platform}";
> +  };
> +
> +  phases = [ "installPhase" ];

I think the rules are different for the build-support stuff.

If you don't need certain phases, you can usually just ignore them, or optionally disable them with attrs like `dontUnpack`, `dontConfigure`, `dontBuild`, etc. if they are causing errors. You can read more about what's available here: https://nixos.org/manual/nixpkgs/stable/#sec-stdenv-phases
