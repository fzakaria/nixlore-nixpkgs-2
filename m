From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxen: init at 9.1.3
Date: Thu, 15 Jul 2021 21:24:50 +0000
Message-ID: <129573.rc670815298@nixpkgs.nixlore.dev>
In-Reply-To: <129573.patch.e88e934dbbdd@nixpkgs.nixlore.dev>
References: <129573@nixpkgs.nixlore.dev> <129573.patch.e88e934dbbdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129573#discussion_r670815298
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/oxen/default.nix b/pkgs/applications/blockchains/oxen/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  postPatch = ''
> +    # remove vendored libraries
> +    rm -r external/rapidjson
> +    sed -i s,/lib/,/lib64/, external/loki-mq/cmake/local-libzmq//LocalLibzmq.cmake
> +  '';
> +
> +  postInstall = ''
> +    rm -R $out/lib $out/include

```suggestion
    rm -r $out/lib $out/include
```
