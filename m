From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s0ix-selftest-tool: init at 2022-11-04
Date: Fri, 03 Feb 2023 05:15:45 +0000
Message-ID: <214238.rc1095363199@nixpkgs.nixlore.dev>
In-Reply-To: <214238.patch.83838cf7b75a@nixpkgs.nixlore.dev>
References: <214238@nixpkgs.nixlore.dev> <214238.patch.83838cf7b75a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214238#discussion_r1095363199
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/s0ix-selftest-tool/default.nix b/pkgs/tools/system/s0ix-selftest-tool/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    chmod +x s0ix-selftest-tool.sh
> +    cp s0ix-selftest-tool.sh $out/bin/s0ix-selftest-tool
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    
    install -Dm555 s0ix-selftest-tool.sh "$out/bin/s0ix-selftest-tool"
    
    runHook postInstall
  '';
```
