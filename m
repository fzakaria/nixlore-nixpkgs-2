From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Thu, 06 Jul 2023 13:20:36 +0000
Message-ID: <241741.rc1254433532@nixpkgs.nixlore.dev>
In-Reply-To: <241741@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#discussion_r1254433532
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/zig-packages/build-zig-package/default.nix b/pkgs/development/zig-packages/build-zig-package/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    runHook preCheck
> +    zig build test
> +    runHook postCheck
> +  '';
> +
> +  installPhase = attrs.installPhase or ''
> +    runHook preInstall
> +    zig build -Drelease-safe -Dcpu=baseline --prefix $out install

Here I would like to hear the opinion of @andrewrk as lang creator:

Usually in autotools software, the command to install is just `make install`, whereas  here it is `zig build $buildFlags install`.
Is this expected? 
To me it looks like the Zig compiler will re-execute the build logic two times, one in buildPhase and again in installPhase.
