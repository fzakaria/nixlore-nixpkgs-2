From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] besttrace: init at 1.3.2
Date: Tue, 21 Dec 2021 20:44:08 +0000
Message-ID: <151567.rc773432261@nixpkgs.nixlore.dev>
In-Reply-To: <151567.patch.1c0aa080b894@nixpkgs.nixlore.dev>
References: <151567@nixpkgs.nixlore.dev> <151567.patch.1c0aa080b894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151567#discussion_r773432261
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/besttrace/default.nix b/pkgs/tools/networking/besttrace/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  postFixup = ''
> +    patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" $out/bin/besttrace
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://www.ipip.net/product/client.html#besttrace";
> +    description = "IPIP.net 开发的加强版 traceroute，附带链路可视化";
> +    license = "custom";

```suggestion
    license = licenses.unfree;
```
