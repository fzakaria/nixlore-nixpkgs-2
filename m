From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deterministic-uname: init
Date: Tue, 10 Jan 2023 21:19:36 +0000
Message-ID: <210102.rc1066358172@nixpkgs.nixlore.dev>
In-Reply-To: <210102.rc1066354212@nixpkgs.nixlore.dev>
References: <210102@nixpkgs.nixlore.dev> <210102.rc1066354212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210102#discussion_r1066358172
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fake-uname/fake-uname.sh b/pkgs/build-support/fake-uname/fake-uname.sh
> @@ -0,0 +1,179 @@
> [...]
> +hardware_platform=0
> +operating_system=0
> +
> +
> +@getopt@/bin/getopt --test > /dev/null && rc=$? || rc=$?
> +if [[ $rc -ne 4 ]]; then
> +  # This shouldn't happen.
> +  echo "Warning: Enhanced getopt not supported, please open an issue." >&2

added `in nixpkgs` to both here and lsb_release
