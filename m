From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: enable failglob
Date: Fri, 12 Nov 2021 14:34:43 +0000
Message-ID: <142860.rc748334706@nixpkgs.nixlore.dev>
In-Reply-To: <142860@nixpkgs.nixlore.dev>
References: <142860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142860#discussion_r748334706
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libuv/default.nix b/pkgs/development/libraries/libuv/default.nix
> @@ -20,6 +20,7 @@ stdenv.mkDerivation rec {
>        "threadpool_multiple_event_loops" # times out on slow machines
>        "get_passwd" # passed on NixOS but failed on other Linuxes
>        "tcp_writealot" "udp_multicast_join" "udp_multicast_join6" # times out sometimes
> +      "udp_send_unreachable" # Assertion failed in test/test-udp-send-unreachable.c on line 86: 0 && "unexpected error"

I wonder what [this](https://github.com/libuv/libuv/blob/6ce14710da7079eb248868171f6343bc409ea3a4/test/test-udp-send-unreachable.c#L86) has to do with `failglob`, can you please elaborate?
