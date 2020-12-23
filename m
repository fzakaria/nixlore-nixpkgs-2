From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remarkable-linux-client: init at unstable-2017-10-27
Date: Wed, 23 Dec 2020 10:04:21 +0000
Message-ID: <107450.rc547877685@nixpkgs.nixlore.dev>
In-Reply-To: <107450.patch.6c004c06876a@nixpkgs.nixlore.dev>
References: <107450@nixpkgs.nixlore.dev> <107450.patch.6c004c06876a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107450#discussion_r547877685
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/remarkable-linux-client/default.nix b/pkgs/applications/office/remarkable-linux-client/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +    patchelf --set-interpreter \
> +      "${glibc}/lib/ld-linux-x86-64.so.2" \
> +      "$out/bin/reMarkable"
> +
> +    patchelf \
> +      --set-rpath \
> +      "$out/lib:${libsForQt512.karchive}/lib:${qtdeclarative}/lib:${qtsvg}/lib:${qtbase.out}/lib:${qtwebsockets}/lib:${libGLU}/lib:${stdenv.cc.cc.lib}/lib:${libGL}/lib" \

Consider `lib.makeSearchPath`
