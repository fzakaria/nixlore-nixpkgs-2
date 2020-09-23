From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: unrevert logging changes
Date: Wed, 23 Sep 2020 15:50:41 +0000
Message-ID: <98562.rc493702927@nixpkgs.nixlore.dev>
In-Reply-To: <98562.patch.5f64c067e76c@nixpkgs.nixlore.dev>
References: <98562@nixpkgs.nixlore.dev> <98562.patch.5f64c067e76c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98562#discussion_r493702927
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
> @@ -65,6 +65,12 @@ rec {
> [...]
>  
>            LOGFILE=/dev/null tests='exec(os.environ["testScript"])' ${driver}/bin/nixos-test-driver
> +
> +          for i in */xchg/coverage-data; do
> +            mkdir -p $out/coverage-data
> +            mv $i $out/coverage-data/$(dirname $(dirname $i))
> +          done
> +>>>>>>> parent of 59b6664f15c... Revert "Merge pull request #96254 from Mic92/logging"

This should not be here:
