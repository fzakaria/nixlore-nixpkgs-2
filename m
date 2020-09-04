From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Restructure acme module
Date: Fri, 04 Sep 2020 18:49:42 +0000
Message-ID: <91121.rc483794397@nixpkgs.nixlore.dev>
In-Reply-To: <91121.patch.34b5c5c1a408@nixpkgs.nixlore.dev>
References: <91121@nixpkgs.nixlore.dev> <91121.patch.34b5c5c1a408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91121#discussion_r483794397
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/acme.nix b/nixos/tests/acme.nix
> @@ -175,69 +178,67 @@ in import ./make-test-python.nix ({ lib, ... }: {
> [...]
> -                    -servername {domain} -connect {domain}:443 < /dev/null 2>&1 \
> -                    | tee /proc/self/fd/2
> -                  """
> -              ).format(domain=domain)
> +
> +      def check_connection(node, domain, retries=3):
> +          if retries == 0:
> +              assert False

`assert retries >= 0`?
