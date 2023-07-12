From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edwood: init at 0.3.1
Date: Wed, 12 Jul 2023 22:49:25 +0000
Message-ID: <243163.rc1261795932@nixpkgs.nixlore.dev>
In-Reply-To: <243163.patch.277cfaf3287b@nixpkgs.nixlore.dev>
References: <243163@nixpkgs.nixlore.dev> <243163.patch.277cfaf3287b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243163#discussion_r1261795932
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/edwood/default.nix b/pkgs/applications/editors/edwood/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  postInstall = ''
> +    mkdir -p $out/share
> +    cp -r build/font $out/share
> +
> +    wrapProgram $out/bin/edwood \
> +      --prefix PATH : ${lib.makeBinPath [ "${plan9port}/plan9" ]} \
> +      --set PLAN9 $out/share

```suggestion
      --set PLAN9 $out/share # edwood bundled font path
```
