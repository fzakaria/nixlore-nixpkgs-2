From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add systemverilog plugin to yosys
Date: Mon, 22 Aug 2022 02:23:31 +0000
Message-ID: <173225.rc950954599@nixpkgs.nixlore.dev>
In-Reply-To: <173225.patch.3db955db9188@nixpkgs.nixlore.dev>
References: <173225@nixpkgs.nixlore.dev> <173225.patch.3db955db9188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173225#discussion_r950954599
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/surelog/default.nix b/pkgs/applications/science/logic/surelog/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "SystemVerilog 2017 Pre-processor, Parser, Elaborator, UHDM Compiler";
> +    homepage = "https://github.com/chipsalliance/Surelog";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ matthuszagh ];
> +    platforms = lib.platforms.all;

We should exclude darwin for now, it seems to be crashing on that platform, see the 'neutral' test.
( https://github.com/NixOS/nixpkgs/pull/173225/checks?check_run_id=7942907230 )
