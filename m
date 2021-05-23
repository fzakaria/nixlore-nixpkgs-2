From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Synology Drive Client: init at 2.0.4
Date: Sun, 23 May 2021 16:47:54 +0000
Message-ID: <123493.rc637572907@nixpkgs.nixlore.dev>
In-Reply-To: <123493.patch.d96cbea14554@nixpkgs.nixlore.dev>
References: <123493@nixpkgs.nixlore.dev> <123493.patch.d96cbea14554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123493#discussion_r637572907
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/synology-drive-client/default.nix b/pkgs/applications/networking/synology-drive-client/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out
> +    for _src in $srcs; do
> +      dpkg -x $_src $out
> +    done
> +    rm -rf $out/usr/lib/nautilus
> +    rm -rf $out/opt/Synology/SynologyDrive/package/cloudstation/icon-overlay

```suggestion
    rm -r $out/usr/lib/nautilus
    rm -r $out/opt/Synology/SynologyDrive/package/cloudstation/icon-overlay
```
