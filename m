From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] panoply: init at 5.0.6
Date: Fri, 27 May 2022 23:10:28 +0000
Message-ID: <174758.rc884025156@nixpkgs.nixlore.dev>
In-Reply-To: <174758.rc883801405@nixpkgs.nixlore.dev>
References: <174758@nixpkgs.nixlore.dev> <174758.rc883801405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174758#discussion_r884025156
X-GitHub-Login: markuskowa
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

It is a sub directory which contains the java files. The startup script expects it in the same directory. It is possible to put it somewhere else but then the script needs to be patched, adding more complexity.
