From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factplusplus: init at 1.6.5
Date: Mon, 10 Oct 2022 08:54:10 +0000
Message-ID: <194714.rc991050356@nixpkgs.nixlore.dev>
In-Reply-To: <194714@nixpkgs.nixlore.dev>
References: <194714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194714#discussion_r991050356
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/factplusplus/default.nix b/pkgs/applications/science/logic/factplusplus/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    mkdir -p $out/lib
> +    install -m 755 FaCT++.{C,JNI,KE,Kernel}/obj/*.{so,o} $out/lib/
> +    install -m 755 FaCT++/obj/FaCT++ $out/bin/FaCT++
> +  '';
> +
> +   meta = with lib; {
> +    description = "FaCT++ reasoner";
> +    homepage    = http://owl.cs.manchester.ac.uk/tools/fact/;

URL should be quoted. And description cannot start/contain package name so it should be something like
```nix
    description = "Tableaux-based reasoner for expressive Description Logics (DL)";
```

lgpl2 is deprecated. Use more specific one.
