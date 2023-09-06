From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labgrid: 0.4.1 -> 23.0.1
Date: Wed, 06 Sep 2023 10:14:27 +0000
Message-ID: <229883.rc1317062834@nixpkgs.nixlore.dev>
In-Reply-To: <229883.rc1199835039@nixpkgs.nixlore.dev>
References: <229883@nixpkgs.nixlore.dev> <229883.rc1199835039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229883#discussion_r1317062834
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/labgrid/default.nix b/pkgs/development/python-modules/labgrid/default.nix
> @@ -23,23 +23,35 @@
> [...]
> +      --replace '"pexpect==4.8.0"' '"pexpect>=4.8.0"' \
> +      --replace '"pyserial-labgrid>=3.4.0.1"' '"pyserial>=3.4"' \
> +      --replace '"pytest==7.2.2",' "" \
> +      --replace '"pyudev==0.22.0"' '"pyudev>=0.22.0"' \
> +      --replace '"pyusb==1.2.1"' '"pyusb>=1.2.1"' \
> +      --replace '"PyYAML==5.4.1"' '"PyYAML>=5.4.1"' \
> +      --replace '"requests==2.26.0"' '"requests>=2.26.0"' \
> +      --replace '"xmodem==0.4.6"' '"xmodem>=0.4.6"'

This breaks the package since the `requires` line for setuptools is also touched. The next release will remove the requirement to touch these lines anyway.
