From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zxfer: init at 1.1.7
Date: Sun, 08 Jan 2023 04:56:30 +0000
Message-ID: <208338.rc1064082496@nixpkgs.nixlore.dev>
In-Reply-To: <208338.rc1064077913@nixpkgs.nixlore.dev>
References: <208338@nixpkgs.nixlore.dev> <208338.rc1064077913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208338#discussion_r1064082496
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/zxfer/default.nix b/pkgs/applications/system/zxfer/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +      gnugrep
> +      gnused
> +      openssh
> +    ];
> +    fake.external = [
> +      "kldload"
> +      "kldstat"
> +      "svcadm"

yep, more investigation showed that they are builtins from other unixes. I have added comments to reflect their origin.

debian tried packaging kldutils, but seem to have given up, and I am unclear where opensolaris source lives.
