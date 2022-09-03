From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add systemverilog plugin to yosys
Date: Sat, 03 Sep 2022 13:51:07 +0000
Message-ID: <173225.rc962156422@nixpkgs.nixlore.dev>
In-Reply-To: <173225.rc950953690@nixpkgs.nixlore.dev>
References: <173225@nixpkgs.nixlore.dev> <173225.rc950953690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173225#discussion_r962156422
X-GitHub-Login: matthuszagh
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

I _think_ I moved those libraries because they weren't being found otherwise, but I don't honestly remember. I can look into this a bit more closely, but it might take me a few days before I can get to it. In the meantime, I moved pkg back into lib/surelog.
