From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests/gnupg: init
Date: Mon, 06 Feb 2023 10:59:13 +0000
Message-ID: <214910.rc1097231712@nixpkgs.nixlore.dev>
In-Reply-To: <214910@nixpkgs.nixlore.dev>
References: <214910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214910#discussion_r1097231712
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

"paused" seems a bit misleading, as i understand that the logger is switched into a mode where it *drops* all messages?
