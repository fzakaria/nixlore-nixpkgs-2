From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhhyou.lv2: init at unstable-2020-07-31
Date: Mon, 01 Jun 2020 17:38:29 +0000
Message-ID: <89171.rc433385174@nixpkgs.nixlore.dev>
In-Reply-To: <89171.rc432971713@nixpkgs.nixlore.dev>
References: <89171@nixpkgs.nixlore.dev> <89171.rc432971713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89171#discussion_r433385174
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/uhhyou.lv2/default.nix b/pkgs/applications/audio/uhhyou.lv2/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    # patchShebangs dpf/utils/generate-ttl.sh
> +    patchShebangs generate-ttl.sh
> +    cp patch/NanoVG.cpp lib/DPF/dgl/src/NanoVG.cpp
> +  '';
> +
> +  enableParallelBuilding = true;
> +
> +  installPhase = ''

Ideally, you should request upstream to provide a system wide, and [FHS](https://en.wikipedia.org/wiki/Filesystem_Hierarchy_Standard) compatible Makefile. What could be even better is doing it for them in a PR, and then apply that PR as a patch. Could you please do either of the two and link a comment explaining exactly this:

> make install only installs the lv2's and the config, but it istalls to ~/, hardcoded, and it uses the makefile and a python script.
So this was the easier and cleaner solution.

Plus a link to an issue upstream?
