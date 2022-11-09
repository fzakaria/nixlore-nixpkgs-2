From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] rocm-related: 5.3.0 -> 5.3.1 & aggregate
Date: Wed, 09 Nov 2022 10:07:34 +0000
Message-ID: <198770.rc1017729113@nixpkgs.nixlore.dev>
In-Reply-To: <198770.patch.cc0fd062063e@nixpkgs.nixlore.dev>
References: <198770@nixpkgs.nixlore.dev> <198770.patch.cc0fd062063e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198770#discussion_r1017729113
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocsparse/default.nix b/pkgs/development/libraries/rocsparse/default.nix
> @@ -0,0 +1,148 @@
> [...]
> +  pname = "rocsparse";
> +  rocmVersion = "5.3.1";
> +  version = "2.3.2-${rocmVersion}";
> +
> +  outputs = [
> +    "out"
> +  ] ++ lib.optionals (buildTests || buildBenchmarks) [
> +    "test"

How can I run the tests? I get
```bash
$ result-test/bin/rocsparse-test
"hipErrorNoBinaryForGpu: Unable to find code object for all current devices!"
fish: Job 1, 'result-test/bin/rocsparse-test' terminated by signal SIGABRT (Abort)
```
I guess it either needs something in my environment or I have to specify the GPU somewhere?
