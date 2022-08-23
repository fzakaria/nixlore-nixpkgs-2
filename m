From: "bor0" <bor0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portableService: tooling to create portable service images
Date: Tue, 23 Aug 2022 18:18:29 +0000
Message-ID: <161278.rc952971964@nixpkgs.nixlore.dev>
In-Reply-To: <161278.patch.499aebcf340f@nixpkgs.nixlore.dev>
References: <161278@nixpkgs.nixlore.dev> <161278.patch.499aebcf340f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161278#discussion_r952971964
X-GitHub-Login: bor0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/portable-service/default.nix b/pkgs/build-support/portable-service/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +      # empty files to mount over with host's version
> +      touch $out/etc/resolv.conf $out/etc/machine-id
> +
> +      # required for portable services
> +      cp ${os-release} $out/etc/os-release
> +
> +      # units **must** be copied to /etc/systemd/system/
> +      ${lib.forEach units (u: "cp ${u} $out/etc/systemd/system/${u.name};")}

I guess?

```suggestion
      ${lib.forEach units (u: "cp ${u.name} $out/etc/systemd/system/${u.name};")}
```
