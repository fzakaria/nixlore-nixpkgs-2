From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teck-programmer: init at 1.1.1
Date: Tue, 20 Apr 2021 06:27:31 +0000
Message-ID: <118228.rc616379055@nixpkgs.nixlore.dev>
In-Reply-To: <118228.patch.3c0e1f309f69@nixpkgs.nixlore.dev>
References: <118228@nixpkgs.nixlore.dev> <118228.patch.3c0e1f309f69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118228#discussion_r616379055
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/teck-udev-rules/default.nix b/pkgs/os-specific/linux/teck-udev-rules/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  inherit (teck-programmer) src;
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/etc/udev/rules.d
> +    cp 40-teck.rules $out/etc/udev/rules.d
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    install 40-teck.rules -D -t $out/etc/udev/rules.d/
    runHook postInstall
    '';
```
