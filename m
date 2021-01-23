From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: 6.12.3 -> 7.0.211
Date: Sat, 23 Jan 2021 21:53:08 +0000
Message-ID: <110632.rc563203992@nixpkgs.nixlore.dev>
In-Reply-To: <110632.rc563202868@nixpkgs.nixlore.dev>
References: <110632@nixpkgs.nixlore.dev> <110632.rc563202868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110632#discussion_r563203992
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

Yeah looks like while it makes it build it doesn't actually make `nxusbd-legacy` work.

```
❯ result/bin/nxusbd-legacy                                                                                                                                                                       ~/Documents/nixpkgs
result/bin/nxusbd-legacy: /nix/store/i1ip8ywhr89ni1xidv4w1d3s9s0npgyd-nomachine-client-7.0.211/NX/lib/libstdc++.so.6: version `GLIBCXX_3.4.26' not found (required by /nix/store/i1ip8ywhr89ni1xidv4w1d3s9s0npgyd-nomachine-client-7.0.211/NX/lib/libboost_thread.so.1.53.0)
result/bin/nxusbd-legacy: /nix/store/i1ip8ywhr89ni1xidv4w1d3s9s0npgyd-nomachine-client-7.0.211/NX/lib/libstdc++.so.6: version `CXXABI_1.3.9' not found (required by /nix/store/i1ip8ywhr89ni1xidv4w1d3s9s0npgyd-nomachine-client-7.0.211/NX/lib/libboost_thread.so.1.53.0)
result/bin/nxusbd-legacy: /nix/store/i1ip8ywhr89ni1xidv4w1d3s9s0npgyd-nomachine-client-7.0.211/NX/lib/libstdc++.so.6: version `GLIBCXX_3.4.21' not found (required by /nix/store/i1ip8ywhr89ni1xidv4w1d3s9s0npgyd-nomachine-client-7.0.211/NX/lib/libboost_thread.so.1.53.0)
```
