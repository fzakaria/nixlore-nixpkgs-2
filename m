From: "pbar1" <pbar1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sapling: init at 0.1.20221118-210929-cfbb68aa
Date: Sun, 20 Nov 2022 06:30:01 +0000
Message-ID: <201798.rc1027233360@nixpkgs.nixlore.dev>
In-Reply-To: <201798.rc1027231652@nixpkgs.nixlore.dev>
References: <201798@nixpkgs.nixlore.dev> <201798.rc1027231652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201798#discussion_r1027233360
X-GitHub-Login: pbar1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sapling/default.nix b/pkgs/applications/version-management/sapling/default.nix
> @@ -0,0 +1,166 @@
> [...]
> +
> +    sd 'https://files.pythonhosted.org/packages/.*?/.*?/.*?/' "file://$NIX_BUILD_TOP/$sourceRoot/fetched_build_deps/" $sourceRoot/setup.py
> +  '';
> +
> +  SAPLING_OSS_BUILD = "true";
> +  HGNAME = "sl";
> +  SAPLING_VERSION = version;
> +  # FIXME: python -c 'import struct, hashlib; str(struct.unpack(">Q", hashlib.sha1("< SAPLING_VERSION >".encode("ascii")).digest()[:8])[0])'

`SAPLING_VERSION_HASH` seems to be required for the build to succeed. I'm not quite sure where to perform this calculation, but the FIXME comment is what needs to happen.
