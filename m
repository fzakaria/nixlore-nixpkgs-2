From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidal-hifi: init at 4.0.0
Date: Thu, 23 Jun 2022 16:49:20 +0000
Message-ID: <178758.rc905254820@nixpkgs.nixlore.dev>
In-Reply-To: <178758.patch.269f5c7ea050@nixpkgs.nixlore.dev>
References: <178758@nixpkgs.nixlore.dev> <178758.patch.269f5c7ea050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178758#discussion_r905254820
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tidal-hifi/default.nix b/pkgs/applications/audio/tidal-hifi/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +    cp -R "usr/share" "$out/share"
> +    chmod -R g-w "$out"
> +
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    makeWrapper $out/opt/tidal-hifi/${pname} $out/bin/${pname} \

```suggestion
    makeWrapper $out/opt/tidal-hifi/tidal-hifi $out/bin/tidal-hifi \
```
Substituting pname here only makes the code harder to read and less accessible
