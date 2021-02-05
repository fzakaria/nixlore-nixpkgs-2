From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: 2021.2.0 -> 2021.2.1
Date: Fri, 05 Feb 2021 15:29:01 +0000
Message-ID: <112038.c774102726@nixpkgs.nixlore.dev>
In-Reply-To: <112038@nixpkgs.nixlore.dev>
References: <112038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112038#issuecomment-774102726
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm getting:
> 
> ```shell
> [...]
>       warnings.warn(
>   
>   -- Docs: https://docs.pytest.org/en/stable/warnings.html
>   =========================== short test summary info ============================
>   ERROR tests/components/ssdp/test_init.py::test_scan_match_st[pyloop] - Runtim...
>   ====== 2978 passed, 1 skipped, 11 warnings, 1 error in 129.76s (0:02:09) =======
> cannot build derivation '/nix/store/c6l1dl6ac0w74pax975vflqga6795wlv-env.drv': 1 dependencies couldn't be built
> [...]
> ```

I disabled that test 8 minutes ago. It is racy. Do you have an idea why this happens for us, but not for the upstream project? My current assumption is higher concurrency.

Sadly I cannot repro any of the "RuntimeError: Event loop closed" errors on a 6C machine.
