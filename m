From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uptime-kuma: init package and module
Date: Mon, 03 Oct 2022 08:30:34 +0000
Message-ID: <189807.rc985511242@nixpkgs.nixlore.dev>
In-Reply-To: <189807.patch.cde1b1b3d078@nixpkgs.nixlore.dev>
References: <189807@nixpkgs.nixlore.dev> <189807.patch.cde1b1b3d078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189807#discussion_r985511242
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/uptime-kuma/default.nix b/pkgs/servers/monitoring/uptime-kuma/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    ln -s ${deps.package}/lib/node_modules/uptime-kuma/node_modules/ $out
> +    ln -s ${finalAttrs.passthru.ui} $out/dist
> +  '';
> +
> +  passthru = {
> +    tests = {
> +      inherit (nixosTests) uptime-kuma;
> +    };

```suggestion
    tests.uptime-kuma = nixosTests.uptime-kuma;
```

I think this is significantly cleaner and if the name changes it should be updated everywhere so it's not like they could go out of sync

but this is mostly preference
