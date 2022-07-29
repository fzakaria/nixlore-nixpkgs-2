From: "akinomyoga" <akinomyoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blesh: init at 2022-07-24
Date: Fri, 29 Jul 2022 20:55:24 +0000
Message-ID: <181963.rc933611065@nixpkgs.nixlore.dev>
In-Reply-To: <181963.patch.f3e0e5b9930e@nixpkgs.nixlore.dev>
References: <181963@nixpkgs.nixlore.dev> <181963.patch.f3e0e5b9930e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181963#discussion_r933611065
X-GitHub-Login: akinomyoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/blesh/default.nix b/pkgs/shells/bash/blesh/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    chmod +x "$out/bin/blesh-share"
> +
> +    mkdir -p "$out/share/lib"
> +    cat <<EOF >"$out/share/lib/_package.sh"
> +    _ble_base_package_type=nix
> +
> +    function ble/base/package:nix/update {
> +      echo "Ble.sh is installed by Nix. You can update it there." >/dev/stderr

I prefer to use `&2` over `/dev/stderr`. `/dev/stderr` is not POSIX.

```suggestion
      echo "Ble.sh is installed by Nix. You can update it there." >&2
```
