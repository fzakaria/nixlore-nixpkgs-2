From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hid-tmff2: init at v0.81
Date: Fri, 10 Nov 2023 10:19:22 +0000
Message-ID: <257386.rc1389208074@nixpkgs.nixlore.dev>
In-Reply-To: <257386.patch.546fc20314e7@nixpkgs.nixlore.dev>
References: <257386@nixpkgs.nixlore.dev> <257386.patch.546fc20314e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257386#discussion_r1389208074
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hid-tmff2/default.nix b/pkgs/os-specific/linux/hid-tmff2/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, lib, fetchFromGitHub, kernel }:
> +
> +stdenv.mkDerivation {
> +  pname = "hid-tmff2";
> +  version = "v0.81";

```suggestion
  # https://github.com/Kimplul/hid-tmff2/blob/ca168637fbfb085ebc9ade0c47fa0653dac5d25b/dkms/dkms-install.sh#L12
  version = "0.81";
```

No v prefix in `version`

A version in a file instead of in a git tag (and in this case a file) is a bit useless for distros because update tools often use releases/tags to determine when a new version is available
