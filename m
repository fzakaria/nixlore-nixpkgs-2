From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: 6.12.3 -> 7.0.211
Date: Sun, 24 Jan 2021 00:13:58 +0000
Message-ID: <110632.rc563216254@nixpkgs.nixlore.dev>
In-Reply-To: <110632.rc563202868@nixpkgs.nixlore.dev>
References: <110632@nixpkgs.nixlore.dev> <110632.rc563202868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110632#discussion_r563216254
X-GitHub-Login: SuperSandro2000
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

autoPatchelfHook should detect it if you add boost to buildInputs.
Can you add a check that executes the binary with maybe --help or --version to catch this in the future?
