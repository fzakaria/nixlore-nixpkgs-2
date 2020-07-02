From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esphome: 1.14.4 -> 1.14.5
Date: Thu, 02 Jul 2020 14:25:57 +0000
Message-ID: <91804.c653037796@nixpkgs.nixlore.dev>
In-Reply-To: <91804@nixpkgs.nixlore.dev>
References: <91804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91804#issuecomment-653037796
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, it seems to be missing click just now?! They don't mention that in requirements.txt nor setup.py.
```
Traceback (most recent call last):
  File "/nix/store/0y569sgcc10lhmd9b7fnzg0pxpbzdwfv-esphome-1.14.5/bin/.esphome-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/0y569sgcc10lhmd9b7fnzg0pxpbzdwfv-esphome-1.14.5/lib/python3.8/site-packages/esphome/__main__.py", line 566, in main
    return run_esphome(sys.argv)
  File "/nix/store/0y569sgcc10lhmd9b7fnzg0pxpbzdwfv-esphome-1.14.5/lib/python3.8/site-packages/esphome/__main__.py", line 535, in run_esphome
    return PRE_CONFIG_ACTIONS[args.command](args)
  File "/nix/store/0y569sgcc10lhmd9b7fnzg0pxpbzdwfv-esphome-1.14.5/lib/python3.8/site-packages/esphome/__main__.py", line 369, in command_update_all
    import click
ModuleNotFoundError: No module named 'click'
```
Seems they use argparse usually, but fall back to click for update-all.

https://github.com/esphome/esphome/blob/dev/esphome/__main__.py#L364
