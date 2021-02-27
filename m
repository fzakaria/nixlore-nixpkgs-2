From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiohttp: 3.7.3 -> 3.7.4
Date: Sat, 27 Feb 2021 12:08:39 +0000
Message-ID: <114556.rc584113566@nixpkgs.nixlore.dev>
In-Reply-To: <114556.patch.48ebb82c32b7@nixpkgs.nixlore.dev>
References: <114556@nixpkgs.nixlore.dev> <114556.patch.48ebb82c32b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114556#discussion_r584113566
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohttp/default.nix b/pkgs/development/python-modules/aiohttp/default.nix
> @@ -3,82 +3,77 @@
> [...]
> -    "aiohttp_request_coroutine"
> -    "server_close_keepalive_connection"
> -    "connector"
> -    "client_disconnect"
> -    "handle_keepalive_on_closed_connection"
> -    "proxy_https_bad_response"
> -    "partially_applied_handler"
> -    "middleware"

These tests were working for me on x86_64-linux. Since they were disabled for loopback connections I assume those were darwin failures. I added 

```
__darwinAllowLocalNetworking = true;
```

instead. Needs someone on darwin to verify.
