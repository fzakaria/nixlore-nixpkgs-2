From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch-bin: 1.10.0 -> 1.11.0
Date: Wed, 23 Mar 2022 18:42:47 +0000
Message-ID: <164712.c1076693927@nixpkgs.nixlore.dev>
In-Reply-To: <164712@nixpkgs.nixlore.dev>
References: <164712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164712#issuecomment-1076693927
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

coqui-trainer isn't building on python310 but I don't view that as a blocker for merging this. Lots of packages still failing on python310.
```
error: builder for '/nix/store/1x2jysbhgkd22dpaaa5rwq0z7zjwpfxr-python3.10-coqui-trainer-0.0.5.drv' failed with exit code 1;
       last 10 log lines:
       >     File "/nix/store/5gdg9a31yh18gsky303g6id7w2da9pvk-python3.10-setuptools-57.2.0/lib/python3.10/site-packages/setuptools/build_meta.py", line 258, in run_setup
       >       super(_BuildMetaLegacyBackend,
       >     File "/nix/store/5gdg9a31yh18gsky303g6id7w2da9pvk-python3.10-setuptools-57.2.0/lib/python3.10/site-packages/setuptools/build_meta.py", line 150, in run_setup
       >       exec(compile(code, __file__, 'exec'), locals())
       >     File "setup.py", line 36, in <module>
       >       raise RuntimeError(
       >   RuntimeError: Coqui-Trainer requires python >= 3.6 and <=3.10 but your Python version is 3.10.2 (main, Jan 13 2022, 19:06:22) [GCC 10.3.0]
       >   Preparing metadata (pyproject.toml) ... error
       > WARNING: Discarding file:///build/source. Command errored out with exit status 1: /nix/store/7mv9crg6y9bxgn39ynhkkwi3lhhsqhaj-python3-3.10.2/bin/python3.10 /nix/store/gximmp563q6s55srwds37hvx5mhacsxy-python3.10-pip-21.3.1/lib/python3.10/site-packages/pip/_vendor/pep517/in_process/_in_process.py prepare_metadata_for_build_wheel /build/tmp3s5v5if6 Check the logs for full command output.
       > ERROR: Command errored out with exit status 1: /nix/store/7mv9crg6y9bxgn39ynhkkwi3lhhsqhaj-python3-3.10.2/bin/python3.10 /nix/store/gximmp563q6s55srwds37hvx5mhacsxy-python3.10-pip-21.3.1/lib/python3.10/site-packages/pip/_vendor/pep517/in_process/_in_process.py prepare_metadata_for_build_wheel /build/tmp3s5v5if6 Check the logs for full command output.
```
