From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.ibis-framework: 1.3.0 -> 2.1.1
Date: Fri, 21 Jan 2022 20:58:16 +0000
Message-ID: <155850.rc789989891@nixpkgs.nixlore.dev>
In-Reply-To: <155850.rc789989259@nixpkgs.nixlore.dev>
References: <155850@nixpkgs.nixlore.dev> <155850.rc789989259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155850#discussion_r789989891
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
> @@ -1,65 +1,146 @@
> [...]
> +
> +    pytest --numprocesses auto \
> +      ibis/tests \
> +      ibis/backends/tests \
> +      ibis/backends/{${lib.concatStringsSep "," backends}}/tests \
> +      -k '${lib.concatMapStringsSep " and " (test: "not ${test}") disabledTests}'
> +
> +    runHook postCheck

I suppose it can, I sometimes forget about `pytestFlagsArray` 😅
