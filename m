From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol: init at 1.1.1
Date: Wed, 16 Aug 2023 10:22:24 +0000
Message-ID: <248972.rc1295690617@nixpkgs.nixlore.dev>
In-Reply-To: <248972.patch.0824756d056e@nixpkgs.nixlore.dev>
References: <248972@nixpkgs.nixlore.dev> <248972.patch.0824756d056e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248972#discussion_r1295690617
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/coolercontrol/coolercontrol-liqctld.nix b/pkgs/applications/system/coolercontrol/coolercontrol-liqctld.nix
> @@ -0,0 +1,40 @@
> [...]
> +    install -Dm444 "${src}/packaging/systemd/coolercontrol-liqctld.service" -t "$out/lib/systemd/system"
> +    substituteInPlace "$out/lib/systemd/system/coolercontrol-liqctld.service" \
> +      --replace '/usr/bin' "$out/bin"
> +  '';
> +
> +  meta = meta // {
> +    description = "${meta.description} (Liquidctl Daemon)";
> +  };

```suggestion
    mainProgram = "coolercontrol-liqctld";
  };
```
