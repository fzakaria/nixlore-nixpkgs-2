From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add systemverilog plugin to yosys
Date: Sun, 21 Aug 2022 00:02:52 +0000
Message-ID: <173225.rc950763214@nixpkgs.nixlore.dev>
In-Reply-To: <173225.patch.3db955db9188@nixpkgs.nixlore.dev>
References: <173225@nixpkgs.nixlore.dev> <173225.patch.3db955db9188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173225#discussion_r950763214
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/surelog/default.nix b/pkgs/applications/science/logic/surelog/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    (python3.withPackages (p: with p; [
> +      psutil
> +      orderedmultidict
> +    ]))
> +  ];
> +
> +  postInstall = ''
> +    mv $out/lib/surelog/* $out/lib/

there is also a pkg/ directory, which we should probably leave in lib/surelog (it is some pre-generated parsed UVM code).

The libflatbuffers and antlr runtime library it also creates is a little annoying, I'll try to upstream a change in which these are taken from the system instead of if available.
