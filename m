From: "shikanime" <shikanime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.dbt-core: init at 1.0.0
Date: Mon, 06 Dec 2021 23:00:34 +0000
Message-ID: <146767.c987334609@nixpkgs.nixlore.dev>
In-Reply-To: <146767@nixpkgs.nixlore.dev>
References: <146767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146767#issuecomment-987334609
X-GitHub-Login: shikanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabaff This is my first contribution, I'm now facing a dependency constraint issue with the package (and his transient dependencies) I'm integrating into nixpkgs.

Is there a particular practice I should follow or documentation on contributors I should consult?

For example, the `json-rpc` package is at version 1.13 in nixpkgs and one of my `dbt-core` transient dependency requires a lower version.
```log
Processing ./dbt_core-0.21.0-py3-none-any.whl
ERROR: Could not find a version that satisfies the requirement json-rpc<2,>=1.12 (from dbt-core) (from versions: none)
ERROR: No matching distribution found for json-rpc<2,>=1.12
error: builder for '/nix/store/ymn69fh0g1va7rfm34j7yv301dk9pa5a-python3.9-dbt-core-0.21.0.drv' failed with exit code 1;
       last 10 log lines:
       > adding 'dbt_core-0.21.0.dist-info/top_level.txt'
       > adding 'dbt_core-0.21.0.dist-info/RECORD'
       > removing build/bdist.macosx-10.6-x86_64/wheel
       > Finished executing setuptoolsBuildPhase
       > installing
       > Executing pipInstallPhase
       > /private/tmp/nix-build-python3.9-dbt-core-0.21.0.drv-1/dbt-core-0.21.0/dist /private/tmp/nix-build-python3.9-dbt-core-0.21.0.drv-1/dbt-core-0.21.0
       > Processing ./dbt_core-0.21.0-py3-none-any.whl
       > ERROR: Could not find a version that satisfies the requirement json-rpc<2,>=1.12 (from dbt-core) (from versions: none)
       > ERROR: No matching distribution found for json-rpc<2,>=1.12
       For full logs, run 'nix log /nix/store/ymn69fh0g1va7rfm34j7yv301dk9pa5a-python3.9-dbt-core-0.21.0.drv'.
```
