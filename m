From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: 6.12.3 -> 7.0.211
Date: Sun, 24 Jan 2021 20:20:12 +0000
Message-ID: <110632.rc563344298@nixpkgs.nixlore.dev>
In-Reply-To: <110632.rc563202868@nixpkgs.nixlore.dev>
References: <110632@nixpkgs.nixlore.dev> <110632.rc563202868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110632#discussion_r563344298
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/nomachine-client/default.nix b/pkgs/tools/admin/nomachine-client/default.nix
> @@ -49,6 +49,9 @@ in
>        cp -r bin lib share $out/NX/
>  
>        ln -s $out/NX/bin $out/bin
> +      cp ${lib.getLib systemd}/lib/libudev.so $out/NX/lib/libudev.so.0
> +      cp ${lib.getLib boost}/lib/libboost_system.so $out/NX/lib/libboost_system.so.1.53.0
> +      cp ${lib.getLib boost}/lib/libboost_thread.so $out/NX/lib/libboost_thread.so.1.53.0

Does that 1.53 mean the package we'd need to have in master would be `boost153`? If so, yeah the lowest version in nixpkgs is `boost155`. And in that case, what's the suggested path forward? Add a `boost153` or just somehow kill the `nxusbd-legacy` support in this package?
