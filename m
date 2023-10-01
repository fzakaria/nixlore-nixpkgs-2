From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-exporter: fix static build
Date: Sun, 01 Oct 2023 01:44:20 +0000
Message-ID: <258169.rc1342039820@nixpkgs.nixlore.dev>
In-Reply-To: <258169.patch.4d93f6e3a3bd@nixpkgs.nixlore.dev>
References: <258169@nixpkgs.nixlore.dev> <258169.patch.4d93f6e3a3bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258169#discussion_r1342039820
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/wireguard-exporter.nix b/pkgs/servers/monitoring/prometheus/wireguard-exporter.nix
> @@ -13,6 +13,8 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoSha256 = "sha256-NsxGpjuZPpz4gCJRp5IOcfRFh8DTud47nV2bE0/kc2Q=";
>  
> +  patchPhase = "rm .cargo/config.toml";

```suggestion
  postPatch = ''
    # drop hardcoded linker names, fixing static build
    rm .cargo/config.toml
  '';
```
