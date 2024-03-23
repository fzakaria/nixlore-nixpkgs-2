From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-cloud: init at 0.129.0
Date: Sat, 23 Mar 2024 10:35:33 +0000
Message-ID: <239378.rc1536611007@nixpkgs.nixlore.dev>
In-Reply-To: <239378.rc1508315116@nixpkgs.nixlore.dev>
References: <239378@nixpkgs.nixlore.dev> <239378.rc1508315116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239378#discussion_r1536611007
X-GitHub-Login: tie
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

I thought that platform patterns are supposed to be the modern format? Anyway, I think this particular case should be a pattern to reject `GO386=softfloat` host platform, or at least document that it is not supported since currently Nixpkgs doesn’t have a facility to check this platform feature.

https://github.com/NixOS/nixpkgs/blob/53d1f0945b7f93a2dd6685a51960be56b369bb6f/lib/meta.nix#L80-L86
