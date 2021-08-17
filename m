From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos test ref/04 better control test env symbols
Date: Tue, 17 Aug 2021 20:32:58 +0000
Message-ID: <125992.rc690701698@nixpkgs.nixlore.dev>
In-Reply-To: <125992.rc646175886@nixpkgs.nixlore.dev>
References: <125992@nixpkgs.nixlore.dev> <125992.rc646175886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125992#discussion_r690701698
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -958,6 +949,37 @@ def subtest(name: str) -> Iterator[None]:
> [...]
> +    general_symbols = dict(
> +        os=os,
> +        log=globals().get("log"),  # extracting those symbol keys
> +        machines=globals().get("machines"),  # without being initialized
> +        start_all=start_all,
> +        create_machine=create_machine,
> +        # run_tests=run_tests,
> +        # join_all=join_all,

I think the `join_all` method is valuable and it doesn't hurt to continue to expose it. So, i would be more in favor of exposing it. (However, if we don't expose `join_all`, would it be still useful to keep this method? IIUC, it could not be used.)
Regarding the `run_tests` method, it looks more like a private method that doesn't need to be exposed.
