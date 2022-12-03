From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hugegraph: init at 1.0.0
Date: Sat, 03 Dec 2022 01:12:45 +0000
Message-ID: <200756.rc1038656256@nixpkgs.nixlore.dev>
In-Reply-To: <200756.patch.ae274736203e@nixpkgs.nixlore.dev>
References: <200756@nixpkgs.nixlore.dev> <200756.patch.ae274736203e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200756#discussion_r1038656256
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/janusgraph/unwrapped.nix b/pkgs/servers/nosql/janusgraph/unwrapped.nix
> @@ -0,0 +1,93 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    unzip -q janusgraph-dist/target/janusgraph-full-*.zip -d $out
> +    f=("$out"/*) && mv "$out"/*/* "$out" && rmdir "''${f[@]}"
> +    runHook postInstall
> +  '';

meta is missing
