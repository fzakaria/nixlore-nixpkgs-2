From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yabridge,yabridgectl: init at 3.0.0
Date: Mon, 15 Feb 2021 00:06:58 +0000
Message-ID: <108835.rc575887230@nixpkgs.nixlore.dev>
In-Reply-To: <108835.patch.26a970df503c@nixpkgs.nixlore.dev>
References: <108835@nixpkgs.nixlore.dev> <108835.patch.26a970df503c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108835#discussion_r575887230
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/yabridge/default.nix b/pkgs/tools/audio/yabridge/default.nix
> @@ -0,0 +1,129 @@
> [...]
> +  installPhase = ''
> +    mkdir -p "$out/bin" "$out/lib"
> +    cp yabridge-group.exe "$out/bin"
> +    cp yabridge-group.exe.so "$out/bin"
> +    cp yabridge-host.exe "$out/bin"
> +    cp yabridge-host.exe.so "$out/bin"
> +    cp libyabridge-vst2.so "$out/lib"
> +    cp libyabridge-vst3.so "$out/lib"

```suggestion
    mkdir -p $out/bin $out/lib
    cp yabridge-group.exe{,so} $out/bin
    cp yabridge-host.exe{,so} $out/bin
    cp libyabridge-vst2.so $out/lib
    cp libyabridge-vst3.so $out/lib
```
