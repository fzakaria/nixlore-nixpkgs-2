From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zxfer: init at 1.1.7
Date: Sun, 08 Jan 2023 03:43:12 +0000
Message-ID: <208338.rc1064077547@nixpkgs.nixlore.dev>
In-Reply-To: <208338.patch.72d43ddf5280@nixpkgs.nixlore.dev>
References: <208338@nixpkgs.nixlore.dev> <208338.patch.72d43ddf5280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208338#discussion_r1064077547
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/zxfer/default.nix b/pkgs/applications/system/zxfer/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +      --replace 'AWK=$( which awk )'     'AWK=${gawk}/bin/awk' \
> +      --replace 'AWK=$( which gawk )'    'AWK=${gawk}/bin/awk' \
> +      --replace 'LCAT=""'                'LCAT=${coreutils}/bin/cat' \
> +      --replace 'LZFS=$( which zfs )'    'LZFS=${zfs}/bin/zfs' \
> +      --replace 'RSYNC=$( which rsync )' 'RSYNC=${rsync}/bin/rsync'
> +  '';
> +
> +  nativeBuildInputs = [ installShellFiles makeWrapper ];

```suggestion
  nativeBuildInputs = [ installShellFiles ];
```

Ditto :)
