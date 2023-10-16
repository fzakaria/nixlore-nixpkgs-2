From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pylutron-caseta: 0.18.2 -> 0.18.3
Date: Mon, 16 Oct 2023 04:25:40 +0000
Message-ID: <259720.c1763704637@nixpkgs.nixlore.dev>
In-Reply-To: <259720@nixpkgs.nixlore.dev>
References: <259720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259720#issuecomment-1763704637
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need `async-timeout` for pythonOlder "3.11".
```
error: builder for '/nix/store/9c8mgfssi6p6a0hsbkblqijxvbww16ld-python3.10-pylutron-caseta-0.18.3.drv' failed with exit code 2;
       last 10 log lines:
       >     from async_timeout import timeout as asyncio_timeout
       > E   ModuleNotFoundError: No module named 'async_timeout'
       > collected 7 items / 1 error                                                    
       >
       > =========================== short test summary info ============================
       > FAILED tests/test_smartbridge.py
       > !!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
       >
       > Results (0.15s):
       > /nix/store/3pfjacvdg9f491lfqc9qb2d0nknx73fb-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/9c8mgfssi6p6a0hsbkblqijxvbww16ld-python3.10-pylutron-caseta-0.18.3.drv'.
```
https://github.com/gurumitts/pylutron-caseta/blame/0c327110670fa61b5adba0aa9484007403ae77b7/setup.cfg#L15-L17
