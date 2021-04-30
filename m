From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtorrent-jesec: init at 0.9.8-r11
Date: Fri, 30 Apr 2021 12:31:18 +0000
Message-ID: <121058.rc623839729@nixpkgs.nixlore.dev>
In-Reply-To: <121058@nixpkgs.nixlore.dev>
References: <121058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121058#discussion_r623839729
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/p2p/jesec-rtorrent/default.nix b/pkgs/tools/networking/p2p/jesec-rtorrent/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  cmakeFlags = [
> +    (optionalString (!xmlRpcSupport) "-DUSE_XMLRPC=NO")
> +    (optionalString (!jsonRpcSupport) "-DUSE_JSONRPC=NO")
> +  ];
> +
> +  postFixup = ''
> +    mv $out/bin/rtorrent $out
> +    makeWrapper $out/rtorrent $out/bin/rtorrent --set RTORRENT_CA_BUNDLE ${cacert}/etc/ssl/certs/ca-bundle.crt

```suggestion
    makeWrapper $out/bin/rtorrent --set RTORRENT_CA_BUNDLE ${cacert}/etc/ssl/certs/ca-bundle.crt
```
