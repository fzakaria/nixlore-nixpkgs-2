From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39: 3.9.15 -> 3.9.16; python310: 3.10.8 -> 3.10.9
Date: Thu, 08 Dec 2022 09:52:17 +0000
Message-ID: <204902.c1342400479@nixpkgs.nixlore.dev>
In-Reply-To: <204902@nixpkgs.nixlore.dev>
References: <204902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204902#issuecomment-1342400479
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect claims that `python3Packages.tqdm` was broken by e824b21ba79789daf8cb8bc3e84f42b1f62078fb `python310: 3.10.8 -> 3.10.9` commit:

```
$ nix build --no-link -f. python3Packages.tqdm
...
python3.10-tqdm> ==================================== ERRORS ====================================
python3.10-tqdm> _________________________ ERROR at setup of test_break _________________________
python3.10-tqdm> /nix/store/s9kqmrbvxffp6rxmw48v7gvdj2krhnw2-python3.10-pytest-asyncio-0.19.0/lib/python3.10/site-packages/pytest_asyncio/plugin.py:380: in pytest_fixture_setup
python3.10-tqdm>     old_loop = policy.get_event_loop()
python3.10-tqdm> /nix/store/y1h0x939xk1lfcrqgvbx17m92yp7z441-python3-3.10.9/lib/python3.10/asyncio/events.py:666: in get_event_loop
python3.10-tqdm>     warnings.warn('There is no current event loop',
python3.10-tqdm> E   DeprecationWarning: There is no current event loop
python3.10-tqdm> _______________________ ERROR at teardown of test_break ________________________
python3.10-tqdm> /nix/store/s9kqmrbvxffp6rxmw48v7gvdj2krhnw2-python3.10-pytest-asyncio-0.19.0/lib/python3.10/site-packages/pytest_asyncio/plugin.py:359: in pytest_fixture_post_finalizer
python3.10-tqdm>     loop = policy.get_event_loop()
python3.10-tqdm> /nix/store/y1h0x939xk1lfcrqgvbx17m92yp7z441-python3-3.10.9/lib/python3.10/asyncio/events.py:666: in get_event_loop
python3.10-tqdm>     warnings.warn('There is no current event loop',
python3.10-tqdm> E   DeprecationWarning: There is no current event loop
python3.10-tqdm> _____________________ ERROR at teardown of test_generators _____________________
python3.10-tqdm> /nix/store/s9kqmrbvxffp6rxmw48v7gvdj2krhnw2-python3.10-pytest-asyncio-0.19.0/lib/python3.10/site-packages/pytest_asyncio/plugin.py:359: in pytest_fixture_post_finalizer
python3.10-tqdm>     loop = policy.get_event_loop()
python3.10-tqdm> /nix/store/y1h0x939xk1lfcrqgvbx17m92yp7z441-python3-3.10.9/lib/python3.10/asyncio/events.py:666: in get_event_loop
...
```
