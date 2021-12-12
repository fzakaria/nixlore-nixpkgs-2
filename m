From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colima: init at 0.2.2
Date: Sun, 12 Dec 2021 08:40:05 +0000
Message-ID: <150282.rc767241992@nixpkgs.nixlore.dev>
In-Reply-To: <150282.rc767214999@nixpkgs.nixlore.dev>
References: <150282@nixpkgs.nixlore.dev> <150282.rc767214999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150282#discussion_r767241992
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
> @@ -0,0 +1,41 @@
> +{ lib
> +, buildGoModule
> +, fetchFromGitHub
> +, installShellFiles
> +, go

`buildGo{Module,Package}` is versioned, e.g.

```
  prometheus = callPackage ../servers/monitoring/prometheus {
    buildGoPackage = buildGo115Package;
  };
```
