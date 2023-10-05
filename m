From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lambda-lisp: init at 2022-08-18
Date: Thu, 05 Oct 2023 08:38:59 +0000
Message-ID: <242101.rc1347026434@nixpkgs.nixlore.dev>
In-Reply-To: <242101.rc1346954429@nixpkgs.nixlore.dev>
References: <242101@nixpkgs.nixlore.dev> <242101.rc1346954429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242101#discussion_r1347026434
X-GitHub-Login: cafkafk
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

I added one that covers a few arithmetic operations https://github.com/NixOS/nixpkgs/compare/14317ea8bc1b3b97fac3e577852706cf23da6f02..52bdc84582b499de50f4f4af2035d9eb9bc5ba61
