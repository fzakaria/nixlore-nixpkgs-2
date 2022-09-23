From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: make timeout configurable
Date: Fri, 23 Sep 2022 09:56:50 +0000
Message-ID: <192593.rc978468139@nixpkgs.nixlore.dev>
In-Reply-To: <192593.rc978455524@nixpkgs.nixlore.dev>
References: <192593@nixpkgs.nixlore.dev> <192593.rc978455524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192593#discussion_r978468139
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
> @@ -643,7 +643,7 @@ def check_failure(_: Any) -> bool:
>              return status != 0
>  
>          with self.nested("waiting for failure: {}".format(command)):
> -            retry(check_failure)
> +            retry(check_failure, timeout)

The `retry` function definition: https://github.com/NixOS/nixpkgs/blob/c55b08ac54dc9d50695c6f864282ef3ae39da1ae/nixos/lib/test-driver/test_driver/machine.py#L120
has `timeout` as an optional argument. If we don't set one, takes the default value. Or am I missing something? I was not that sure about that case.
