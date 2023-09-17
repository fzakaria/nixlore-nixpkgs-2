From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrpc: init at 3.2.0
Date: Sun, 17 Sep 2023 17:03:40 +0000
Message-ID: <255574.rc1328118316@nixpkgs.nixlore.dev>
In-Reply-To: <255574.rc1328041816@nixpkgs.nixlore.dev>
References: <255574@nixpkgs.nixlore.dev> <255574.rc1328041816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255574#discussion_r1328118316
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/arrpc/default.nix b/pkgs/applications/networking/instant-messengers/arrpc/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  buildPhase = ''
> +    runHook preBuildPhase
> +    mkdir -p $out/bin
> +
> +    cat <<-EOF > $out/bin/arrpc
> +      #!${runtimeShell}
> +      ${nodejs}/bin/node $out/lib/node_modules/arrpc/src
> +    EOF

How about making a PR and using `fetchpatch` in the expression?
