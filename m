From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] simple-dlna-browser: Add new package
Date: Fri, 13 Jan 2023 12:53:18 +0000
Message-ID: <209769.rc1069405779@nixpkgs.nixlore.dev>
In-Reply-To: <209769.patch.268feffcaac9@nixpkgs.nixlore.dev>
References: <209769@nixpkgs.nixlore.dev> <209769.patch.268feffcaac9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209769#discussion_r1069405779
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/simple-dlna-browser/default.nix b/pkgs/tools/networking/simple-dlna-browser/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  installPhase = ''
> +    outputWrapper="$out/bin/simple-dlna-browser"
> +    outputWrapped="$out/bin/wrapped-simple-dlna-browser"
> +
> +    mkdir -p $out/bin
> +    cp sh/tools/simple-dlna-browser $outputWrapped
> +    makeWrapper $outputWrapped $outputWrapper \
> +      --prefix PATH : ${lib.makeBinPath buildInputs}

If they are only used for wrapping here then buildInputs above is doing nothing and we can simplify this to 

```suggestion
      --prefix PATH : ${lib.makeBinPath [ gnused socat ]}
```
