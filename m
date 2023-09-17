From: "Anomalocaridid" <Anomalocaridid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrpc: init at 3.2.0
Date: Sun, 17 Sep 2023 17:59:42 +0000
Message-ID: <255574.rc1328124558@nixpkgs.nixlore.dev>
In-Reply-To: <255574.rc1328041816@nixpkgs.nixlore.dev>
References: <255574@nixpkgs.nixlore.dev> <255574.rc1328041816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255574#discussion_r1328124558
X-GitHub-Login: Anomalocaridid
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

Good thinking! Also it looks like they already merged it. Should I bump it to an unstable version and remove the patch or wait until a future release?
