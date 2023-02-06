From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests/gnupg: init
Date: Mon, 06 Feb 2023 13:21:27 +0000
Message-ID: <214910.rc1097368772@nixpkgs.nixlore.dev>
In-Reply-To: <214910.rc1097231712@nixpkgs.nixlore.dev>
References: <214910@nixpkgs.nixlore.dev> <214910.rc1097231712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214910#discussion_r1097368772
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/logger.py b/nixos/lib/test-driver/test_driver/logger.py
> @@ -77,6 +78,15 @@ def drain_log_queue(self) -> None:
>          except Empty:
>              pass
>  
> +    @contextmanager
> +    def paused(self) -> Iterator[None]:
> +        """
> +        Suspends all logging operations

Hm if it's just for cosmetics, I'd just drop this specific patch.
The problem that i see is that we have an accumulating set of patches that do little adaptions here and there but in their sum they undermine architectural goals.

The right way to do this would be introducing a real logging framework that handles verbosity levels. Until then, I think we can live with logs that are a bit too verbose. What do you think?
