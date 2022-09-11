From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hysteria: 1.2.0 -> 1.2.1
Date: Sun, 11 Sep 2022 06:59:11 +0000
Message-ID: <190684.rc967771326@nixpkgs.nixlore.dev>
In-Reply-To: <190684.rc967686073@nixpkgs.nixlore.dev>
References: <190684@nixpkgs.nixlore.dev> <190684.rc967686073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190684#discussion_r967771326
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/hysteria/default.nix b/pkgs/tools/networking/hysteria/default.nix
> @@ -1,21 +1,32 @@
>  { lib
>  , fetchFromGitHub
> -, buildGoModule
> +, buildGo118Module
>  }:
> -buildGoModule rec {
> +buildGo118Module rec {

> In the meantime go 1.18 is the default.

Here was an error that appeared before I changed `buildGoModule` into `buildGo118Module`. Note the penultimate line, I don't know if the version incompatible is the reason, but everything is solved after specifying the 118 version.
```
....
github.com/spf13/viper
github.com/mholt/acmez
github.com/lucas-clemente/quic-go/http3
github.com/HyNetwork/hysteria/pkg/transport
github.com/caddyserver/certmagic
github.com/HyNetwork/hysteria/pkg/core
github.com/prometheus/client_golang/prometheus/promhttp
# github.com/caddyserver/certmagic
../go/pkg/mod/github.com/caddyserver/certmagic@v0.17.1/certmagic.go:408:11: undefined: any
../go/pkg/mod/github.com/caddyserver/certmagic@v0.17.1/certmagic.go:428:13: undefined: any
../go/pkg/mod/github.com/caddyserver/certmagic@v0.17.1/config.go:68:66: undefined: any
../go/pkg/mod/github.com/caddyserver/certmagic@v0.17.1/config.go:1115:80: undefined: any
../go/pkg/mod/github.com/caddyserver/certmagic@v0.17.1/solvers.go:699:7: undefined: any
note: module requires Go 1.18
github.com/folbricht/routedns
....
```

Here is the [full log](https://gist.github.com/oluceps/763726f8f8deb17f4e79eabe83ddfb11)
