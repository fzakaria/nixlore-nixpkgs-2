From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] bootloadhid: init at 2012-12-08
Date: Tue, 07 Feb 2023 01:39:24 +0000
Message-ID: <214397.rc1098088403@nixpkgs.nixlore.dev>
In-Reply-To: <214397.r1286258843@nixpkgs.nixlore.dev>
References: <214397@nixpkgs.nixlore.dev> <214397.r1286258843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214397#discussion_r1098088403
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bootloadhid/default.nix b/pkgs/tools/misc/bootloadhid/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    make
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    chmod +x bootloadHID
> +    cp bootloadHID $out/bin
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    install -Dm555 commandline/bootloadHID "$out/bin/bootloadHID"
    runHook postInstall
  '';
```
