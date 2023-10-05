From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lambda-lisp: init at 2022-08-18
Date: Thu, 05 Oct 2023 07:46:14 +0000
Message-ID: <242101.rc1346954429@nixpkgs.nixlore.dev>
In-Reply-To: <242101.patch.52bdc84582b4@nixpkgs.nixlore.dev>
References: <242101@nixpkgs.nixlore.dev> <242101.patch.52bdc84582b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242101#discussion_r1346954429
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lambda-lisp/default.nix b/pkgs/development/interpreters/lambda-lisp/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +    echo -e "#!${runtimeShell}\n( cat $out/lib/lambdalisp.blc | $out/bin/asc2bin; cat ) | $out/bin/Blc" > lambda-lisp-blc
> +    chmod +x lambda-lisp-blc
> +
> +    install -D -t $out/bin lambda-lisp-blc
> +    runHook postInstall
> +  '';
> +

Is it possible to add some simple tests to installCheckPhase?
