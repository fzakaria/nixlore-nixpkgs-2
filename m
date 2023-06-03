From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] input-leap: init at unstable-2023-05-24
Date: Sat, 03 Jun 2023 00:51:21 +0000
Message-ID: <216003.rc1215049328@nixpkgs.nixlore.dev>
In-Reply-To: <216003.patch.22c78c53de3e@nixpkgs.nixlore.dev>
References: <216003@nixpkgs.nixlore.dev> <216003.patch.22c78c53de3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216003#discussion_r1215049328
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/input-leap/default.nix b/pkgs/applications/misc/input-leap/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    qtWrapperArgs+=(
> +      "''${gappsWrapperArgs[@]}"
> +        --prefix PATH : "${lib.makeBinPath [ openssl ]}"
> +    )
> +  '';
> +  postFixup = ''
> +    substituteInPlace "$out/share/applications/input-leap.desktop" --replace "Exec=input-leap" "Exec=$out/bin/input-leap"
> +  '';

```suggestion

  postFixup = ''  
    substituteInPlace $out/share/applications/input-leap.desktop \
      --replace "Exec=input-leap" "Exec=$out/bin/input-leap"
  '';
```
