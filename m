From: "mschuwalow" <mschuwalow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] async-profiler: init at 1.8.4
Date: Thu, 11 Mar 2021 12:59:55 +0000
Message-ID: <115909.rc592339730@nixpkgs.nixlore.dev>
In-Reply-To: <115909.rc592292930@nixpkgs.nixlore.dev>
References: <115909@nixpkgs.nixlore.dev> <115909.rc592292930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115909#discussion_r592339730
X-GitHub-Login: mschuwalow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/async-profiler/default.nix b/pkgs/development/tools/async-profiler/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  buildInputs = [ jdk8 ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -D "$src/profiler.sh" "$out/bin/async-profiler"
> +    install -D build/jattach "$out/bin/jattach"
> +    install -D build/libasyncProfiler.so "$out/lib/libasyncProfiler.so"
> +    install -D -t "$out/share/java/" build/*.jar

They are being copied from build to $out/share/java
