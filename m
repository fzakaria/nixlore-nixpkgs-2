From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psudohash: init at unstable-2023-05-15
Date: Fri, 28 Jul 2023 01:19:31 +0000
Message-ID: <245421.rc1276984520@nixpkgs.nixlore.dev>
In-Reply-To: <245421.patch.db337899569e@nixpkgs.nixlore.dev>
References: <245421@nixpkgs.nixlore.dev> <245421.patch.db337899569e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245421#discussion_r1276984520
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/psudohash/default.nix b/pkgs/tools/security/psudohash/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin $out/share/${pname}
> +
> +    cp -r . $out/share/${pname}
> +
> +    install -Dm0755 $out/share/${pname}/psudohash.py $out/bin/psudohash

```suggestion
    install -Dm555 psudohash.py $out/bin/psudohash
    install -Dm444 common_padding_values.txt $out/share/psudohash/common_padding_values.txt
```
