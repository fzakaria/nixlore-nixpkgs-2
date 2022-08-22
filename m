From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add systemverilog plugin to yosys
Date: Mon, 22 Aug 2022 02:20:34 +0000
Message-ID: <173225.rc950953690@nixpkgs.nixlore.dev>
In-Reply-To: <173225.patch.3db955db9188@nixpkgs.nixlore.dev>
References: <173225@nixpkgs.nixlore.dev> <173225.patch.3db955db9188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173225#discussion_r950953690
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/surelog/default.nix b/pkgs/applications/science/logic/surelog/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    ctest --output-on-failure
> +    runHook postCheck
> +  '';
> +
> +  postInstall = ''
> +    mv $out/lib/surelog/* $out/lib/
> +    rm -rf $out/lib/surelog
> +    rm -rf $out/lib/pkg

mmh, I mean that we should _keep_ the pkg, in lib/surelog, because I think surelog is expecting it there (though I am not entirely sure if it will find it on Nixos). It is its private set of pre-compiled bulit-ins that it needs to access in certain contexts. I'd probably keep it there for now and we can worry later if that needs to be adapted.

(Also, do we need to move the libraries from `lib/surelog` to `lib` ? I suspect that is so that we can uniformly use it in Nix, so more a question of understanding than critique.
If we do, do we get into trouble for surelog also copying the libflatbuffers and antlr runtime it creates ? I'd probably be more comfortable if they were all together in one private surelog namespace, but I suppose Nix provides us that namespace by definition.
(sorty, Nix noob here))
