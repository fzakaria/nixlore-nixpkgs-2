From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: 2021.9.3 -> 2021.10.0
Date: Sun, 24 Oct 2021 10:21:33 +0000
Message-ID: <142409.c950298105@nixpkgs.nixlore.dev>
In-Reply-To: <142409@nixpkgs.nixlore.dev>
References: <142409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142409#issuecomment-950298105
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building/deploying is broken since this upgrade.
```pytb
ERROR Running command failed: fileno
ERROR Please try running platformio run -d esphome-02f841 -t idedata locally.
Traceback (most recent call last):
  File "/nix/store/cac4xa4l1ylb19l1b2wqm2ps0dh76gd7-esphome-2021.10.1/bin/.esphome-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/cac4xa4l1ylb19l1b2wqm2ps0dh76gd7-esphome-2021.10.1/lib/python3.9/site-packages/esphome/__main__.py", line 815, in main
    return run_esphome(sys.argv)
  File "/nix/store/cac4xa4l1ylb19l1b2wqm2ps0dh76gd7-esphome-2021.10.1/lib/python3.9/site-packages/esphome/__main__.py", line 802, in run_esphome
    rc = POST_CONFIG_ACTIONS[args.command](args, config)
  File "/nix/store/cac4xa4l1ylb19l1b2wqm2ps0dh76gd7-esphome-2021.10.1/lib/python3.9/site-packages/esphome/__main__.py", line 365, in command_run
    exit_code = compile_program(args, config)
  File "/nix/store/cac4xa4l1ylb19l1b2wqm2ps0dh76gd7-esphome-2021.10.1/lib/python3.9/site-packages/esphome/__main__.py", line 186, in compile_program
    idedata = platformio_api.get_idedata(config)
  File "/nix/store/cac4xa4l1ylb19l1b2wqm2ps0dh76gd7-esphome-2021.10.1/lib/python3.9/site-packages/esphome/platformio_api.py", line 149, in get_idedata
    idedata = IDEData(_load_idedata(config))
  File "/nix/store/cac4xa4l1ylb19l1b2wqm2ps0dh76gd7-esphome-2021.10.1/lib/python3.9/site-packages/esphome/platformio_api.py", line 137, in _load_idedata
    data = _run_idedata(config)
  File "/nix/store/cac4xa4l1ylb19l1b2wqm2ps0dh76gd7-esphome-2021.10.1/lib/python3.9/site-packages/esphome/platformio_api.py", line 105, in _run_idedata
    match = re.search(r'{\s*".*}', stdout)
  File "/nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/lib/python3.9/re.py", line 201, in search
    return _compile(pattern, flags).search(string)
TypeError: cannot use a string pattern on a bytes-like object
```
