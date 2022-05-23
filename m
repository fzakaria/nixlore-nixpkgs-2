From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vkdisplayinfo: init at 0.1
Date: Mon, 23 May 2022 06:34:08 +0000
Message-ID: <173947.rc879068588@nixpkgs.nixlore.dev>
In-Reply-To: <173947.patch.108dea5cdacd@nixpkgs.nixlore.dev>
References: <173947@nixpkgs.nixlore.dev> <173947.patch.108dea5cdacd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173947#discussion_r879068588
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/vkdisplayinfo/default.nix b/pkgs/tools/graphics/vkdisplayinfo/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  '';
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    set +o pipefail
> +
> +    $out/bin/vkdisplayinfo 2>&1 | grep -q vkdisplayinfo
> +  '';

```suggestion
  installCheckPhase = ''
    runHook preInstallCheck
    set +o pipefail

    $out/bin/vkdisplayinfo 2>&1 | grep -q vkdisplayinfo
    runHook postInstallCheck
  ' ';
```
