From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman-desktop: init at 0.12.0
Date: Sun, 26 Mar 2023 22:06:25 +0000
Message-ID: <222727.rc1148656364@nixpkgs.nixlore.dev>
In-Reply-To: <222727.patch.55024cd307e4@nixpkgs.nixlore.dev>
References: <222727@nixpkgs.nixlore.dev> <222727.patch.55024cd307e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222727#discussion_r1148656364
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/podman-desktop/default.nix b/pkgs/applications/virtualization/podman-desktop/default.nix
> @@ -0,0 +1,119 @@
> [...]
> +  offlineCache = fetchYarnDeps {
> +    yarnLock = "${self.src}/yarn.lock";
> +    sha256 = "sha256-x0hqNxi6r1i3vBe1tJQl+Oht2St9VIH3Eq27MZLkojA=";
> +  };
> +
> +  patches = [
> +    ./patches/extension-no-download-podman.patch # podman should be installed with nix; disable auto-installation
> +    ./patches/fix-yarn-lock-deterministic.patch

```suggestion
    # podman should be installed with nix; disable auto-installation
    ./extension-no-download-podman.patch 
    ./fix-yarn-lock-deterministic.patch
```
