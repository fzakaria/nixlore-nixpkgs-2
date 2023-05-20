From: "evilmav" <evilmav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.qcodes: init at 0.38.1 and added dependencies
Date: Sat, 20 May 2023 16:31:27 +0000
Message-ID: <231548.rc1199632362@nixpkgs.nixlore.dev>
In-Reply-To: <231548.rc1198314634@nixpkgs.nixlore.dev>
References: <231548@nixpkgs.nixlore.dev> <231548.rc1198314634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231548#discussion_r1199632362
X-GitHub-Login: evilmav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opencensus-ext-azure/default.nix b/pkgs/development/python-modules/opencensus-ext-azure/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  propagatedBuildInputs = [
> +    azure-core
> +    azure-identity
> +    opencensus
> +    psutil
> +    requests
> +  ];
> +

Not really, as it is fetched from PyPi and they haven't included tests into the distribution. The tests are in some [subfolder on github](https://github.com/census-instrumentation/opencensus-python/tree/master/contrib/opencensus-ext-azure) though. But fetching from Github is a bit annoying either as the tags of the actual repository do not match the versions of the extensions in the `contrib/` directory, so maintaining it could be a pita.
