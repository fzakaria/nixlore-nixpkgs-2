From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-get: init at version 0.5.0
Date: Tue, 14 Feb 2023 12:41:37 +0000
Message-ID: <198411.rc1105767582@nixpkgs.nixlore.dev>
In-Reply-To: <198411.patch.0ee523cf5675@nixpkgs.nixlore.dev>
References: <198411@nixpkgs.nixlore.dev> <198411.patch.0ee523cf5675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198411#discussion_r1105767582
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-get/default.nix b/pkgs/applications/version-management/git-and-tools/git-get/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  '';
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X git-get/pkg/cfg.version=${version}"
> +    "-X git-get/pkg/cfg.commit=bdfb8db73ebff9f43f4d2b34bae65d7d041cd92d"
> +    "-X git-get/pkg/cfg.date=2022-10-28"

```suggestion
    "-X git-get/pkg/cfg.commit=v${version}"
    "-X git-get/pkg/cfg.date=1970-01-01"
```
This does not get updated with the default updater but we can make it easy for us and trick a little
