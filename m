From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc11: init at 11.1.0
Date: Fri, 30 Apr 2021 05:05:05 +0000
Message-ID: <121115.r648883784@nixpkgs.nixlore.dev>
In-Reply-To: <121115@nixpkgs.nixlore.dev>
References: <121115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121115#pullrequestreview-648883784
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM
```
$ nix-build -E 'with import ./nixpkgs {}; hello.override { stdenv = gcc11Stdenv; }'
/nix/store/0qjz8255i9ka5gpfr63g1d2h19z5zz8i-hello-2.10
$ ./result/bin/hello --help
Usage: ./result/bin/hello [OPTION]...
Print a friendly, customizable greeting.

  -h, --help          display this help and exit
  -v, --version       display version information and exit

  -t, --traditional       use traditional greeting
  -g, --greeting=TEXT     use TEXT as the greeting message

Report bugs to: bug-hello@gnu.org
GNU Hello home page: <http://www.gnu.org/software/hello/>
General help using GNU software: <http://www.gnu.org/gethelp/>
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
