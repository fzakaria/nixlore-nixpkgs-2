From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-cloud: init at 0.129.0
Date: Thu, 29 Feb 2024 23:41:43 +0000
Message-ID: <239378.rc1508315116@nixpkgs.nixlore.dev>
In-Reply-To: <239378.patch.2c51a5b33c6a@nixpkgs.nixlore.dev>
References: <239378@nixpkgs.nixlore.dev> <239378.patch.2c51a5b33c6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239378#discussion_r1508315116
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yandex-cloud/package.nix b/pkgs/by-name/ya/yandex-cloud/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +      # so we can’t mark this a broken or bad platform if host platform does not
> +      # support SSE2. See also https://github.com/NixOS/nixpkgs/issues/132217
> +      #
> +      # Perhaps it would be possible to mark it as broken if platform declares
> +      # GO386=softfloat once https://github.com/NixOS/nixpkgs/pull/256761 is
> +      # ready and merged.
> +      (isLinux // isi686)
> +    ];

```suggestion
    platforms = [
      "aarch64-darwin"
      "aarch64-linux"
      "i686-linux"
      "x86_64-darwin"
      "x86_64-linux"
    ];
```
we can greatly simplify this. Also i686 is mainly for emulation these days.
