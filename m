From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] panoply: init at 5.0.6
Date: Mon, 30 May 2022 21:40:40 +0000
Message-ID: <174758.rc885086904@nixpkgs.nixlore.dev>
In-Reply-To: <174758.rc883801405@nixpkgs.nixlore.dev>
References: <174758@nixpkgs.nixlore.dev> <174758.rc883801405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174758#discussion_r885086904
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/panoply/default.nix b/pkgs/tools/misc/panoply/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp panoply.sh $out/bin/panoply
> +    cp -r jars $out/bin

We are not going to put a jars directory into $out/bin for a tool. Please move this to share or similar and add a wrapper.
