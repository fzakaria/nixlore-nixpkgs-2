From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos-vm/tests: Refactor nixos-vm tests
Date: Sat, 05 Jun 2021 19:01:32 +0000
Message-ID: <125418.rc646024515@nixpkgs.nixlore.dev>
In-Reply-To: <125418.patch.75750bc905bd@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev> <125418.patch.75750bc905bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418#discussion_r646024515
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -1,1017 +1,70 @@
> [...]
> 
> -    tic = time.time()
> -    run_tests()
> -    toc = time.time()
> -    print("test script finished in {:.2f}s".format(toc - tic))
> +    if not args.interactive():
> +        tic = time.time()
> +        driver.start_all()

Do we actually want this in non interactive mode? I see that basically all scripts include `start_all()` at the top and I can see there could be use cases where the test script needs finer control over how machines (and eventually `vlans`) are started up.

I adopted this from previous code, which might have been code smell / dead code anyways.

Please confirm my analysis.
