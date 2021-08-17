From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos test ref/04 better control test env symbols
Date: Tue, 17 Aug 2021 20:45:10 +0000
Message-ID: <125992.rc690709568@nixpkgs.nixlore.dev>
In-Reply-To: <125992.patch.db614e11d672@nixpkgs.nixlore.dev>
References: <125992@nixpkgs.nixlore.dev> <125992.patch.db614e11d672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125992#discussion_r690709568
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -978,6 +977,37 @@ def subtest(name: str) -> Iterator[None]:
>      return False
>  
>  
> +def _test_symbols() -> Dict[str, Any]:
> +    general_symbols = dict(
> +        os=os,

Why do you expose `os`? 
Is it because it's used by some exiting tests?
