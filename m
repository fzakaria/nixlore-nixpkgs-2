From: "Thlr" <Thlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python-3.10-qtile-0.22.1
Date: Fri, 22 Sep 2023 08:35:22 +0000
Message-ID: <252769.c1731033859@nixpkgs.nixlore.dev>
In-Reply-To: <252769@nixpkgs.nixlore.dev>
References: <252769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252769#issuecomment-1731033859
X-GitHub-Login: Thlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately the solution proposed in https://github.com/NixOS/nixpkgs/issues/252769#issuecomment-1705808486 did not work for me. Rebuilding the system went fine but the problem comes when booting as Qtile just won't start :

```
2023-09-22 10:12:46,030 ERROR libqtile start.py:start():L92 Qtile crashed
Traceback (most recent call last):
  File "/nix/store/x1q1ynf510fd01cds54jza199fkvi1l3-python3-3.10.12-env/lib/python3.10/site-packages/libqtile/scripts/start.py", line 90, in start
    q.loop()
  File "/nix/store/x1q1ynf510fd01cds54jza199fkvi1l3-python3-3.10.12-env/lib/python3.10/site-packages/libqtile/core/manager.py", line 198, in loop
    asyncio.run(self.async_loop())
  File "/nix/store/wlxpsdzfvdanfzh704qmgyzb42qvy4fr-python3-3.10.12/lib/python3.10/asyncio/runners.py", line 44, in run
    return loop.run_until_complete(main)
  File "/nix/store/wlxpsdzfvdanfzh704qmgyzb42qvy4fr-python3-3.10.12/lib/python3.10/asyncio/base_events.py", line 649, in run_until_complete
    return future.result()
  File "/nix/store/x1q1ynf510fd01cds54jza199fkvi1l3-python3-3.10.12-env/lib/python3.10/site-packages/libqtile/core/manager.py", line 226, in async_loop
    self.finalize()
  File "/nix/store/x1q1ynf510fd01cds54jza199fkvi1l3-python3-3.10.12-env/lib/python3.10/site-packages/libqtile/core/manager.py", line 306, in finalize
    self.core.finalize()
  File "/nix/store/x1q1ynf510fd01cds54jza199fkvi1l3-python3-3.10.12-env/lib/python3.10/site-packages/libqtile/backend/x11/core.py", line 170, in finalize
    self.conn.conn.core.DeletePropertyChecked(
  File "/nix/store/x1q1ynf510fd01cds54jza199fkvi1l3-python3-3.10.12-env/lib/python3.10/site-packages/xcffib/xproto.py", line 2828, in DeleteProperty
    return self.send_request(19, buf, is_checked=is_checked)
  File "/nix/store/x1q1ynf510fd01cds54jza199fkvi1l3-python3-3.10.12-env/lib/python3.10/site-packages/xcffib/__init__.py", line 392, in send_request
    seq = self.conn.send_request(flags, xcb_parts + 2, xcb_req)
  File "/nix/store/x1q1ynf510fd01cds54jza199fkvi1l3-python3-3.10.12-env/lib/python3.10/site-packages/xcffib/__init__.py", line 577, in wrapper
    self.invalid()
  File "/nix/store/x1q1ynf510fd01cds54jza199fkvi1l3-python3-3.10.12-env/lib/python3.10/site-packages/xcffib/__init__.py", line 567, in invalid
    raise ConnectionException(err)
xcffib.ConnectionException: xcb connection errors because of socket, pipe and other stream errors.
2023-09-22 10:12:46,031 WARNING libqtile lifecycle.py:_atexit():L37 Qtile will now terminate
```

@arjan-s , in https://github.com/NixOS/nixpkgs/issues/252769#issuecomment-1704972913 you say that the problem comes from another package that was updated and broke the current release of qtile. I don't wand to be rude and maybe I don't understand fully the problem but isn't the core promise of nix (and nixos) to enable devs to **pin** dependencies and package them **with** their application?

I would try your solution of installing the missing libs myself but I am not sure how to proceed here (if you would indulge me I would appreciate a lot). I would also build qtile from master but that looks like a whole other story with its own set of problems.

I think basing my whole system on unstable packages was a mistake in the first place and I should expect these problems but a dependency problem just feels weird.

In lack of a better solution I'll just bite the bullet and move to gnome or hyprland.
