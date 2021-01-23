From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: 6.12.3 -> 7.0.211
Date: Sat, 23 Jan 2021 21:41:27 +0000
Message-ID: <110632.rc563202868@nixpkgs.nixlore.dev>
In-Reply-To: <110632.patch.00138204d098@nixpkgs.nixlore.dev>
References: <110632@nixpkgs.nixlore.dev> <110632.patch.00138204d098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110632#discussion_r563202868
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

This is my attempt to address the following build error. Not sure if it's correct, but it builds and basic remote desktop functionality seems to work fine for me.

```
autoPatchelfHook could not satisfy dependency libboost_thread.so.1.53.0 wanted by /nix/store/7hvl1gpsw22l1q6nr8yk5df760s93ina-nomachine-client-7.0.211/NX/bin/nxusbd-legacy
autoPatchelfHook could not satisfy dependency libudev.so.0 wanted by /nix/store/7hvl1gpsw22l1q6nr8yk5df760s93ina-nomachine-client-7.0.211/NX/bin/nxusbd-legacy
autoPatchelfHook could not satisfy dependency libboost_system.so.1.53.0 wanted by /nix/store/7hvl1gpsw22l1q6nr8yk5df760s93ina-nomachine-client-7.0.211/NX/bin/nxusbd-legacy
Add the missing dependencies to the build inputs or set autoPatchelfIgnoreMissingDeps=true
builder for '/nix/store/xnkdnwp7nwy3z66i5lc61q1grb4pmjsx-nomachine-client-7.0.211.drv' failed with exit code 1
error: build of '/nix/store/xnkdnwp7nwy3z66i5lc61q1grb4pmjsx-nomachine-client-7.0.211.drv' failed
```
