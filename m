From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixopsUnstable broke after upgrade recently
Date: Tue, 05 Jul 2022 18:22:25 +0000
Message-ID: <139532.c1175359781@nixpkgs.nixlore.dev>
In-Reply-To: <139532@nixpkgs.nixlore.dev>
References: <139532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139532#issuecomment-1175359781
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth error running command `nixops info --all` from home directory:
```
Traceback (most recent call last):
  File "/nix/store/cs9brx0b0nwbvr0ca11jhswxs8xzhh56-python3.9-nixops-2.0.0-pre-7220cbd/bin/.nixops-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/h7x6j5ap29nnrf09yf39n8dr0vqj9k19-python3-3.9.13-env/lib/python3.9/site-packages/nixops/__main__.py", line 56, in main
    args.op(args)
  File "/nix/store/h7x6j5ap29nnrf09yf39n8dr0vqj9k19-python3-3.9.13-env/lib/python3.9/site-packages/nixops/script_defs.py", line 426, in op_info
    with network_state(args, False, "nixops info") as sf:
  File "/nix/store/as5aamjfk9da5napyp5hpn6hha6f7cmp-python3-3.9.13/lib/python3.9/contextlib.py", line 119, in __enter__
    return next(self.gen)
  File "/nix/store/h7x6j5ap29nnrf09yf39n8dr0vqj9k19-python3-3.9.13-env/lib/python3.9/site-packages/nixops/script_defs.py", line 102, in network_state
    network = eval_network(get_network_file(args))
  File "/nix/store/h7x6j5ap29nnrf09yf39n8dr0vqj9k19-python3-3.9.13-env/lib/python3.9/site-packages/nixops/script_defs.py", line 60, in get_network_file
    raise ValueError(f"Neither flake.nix nor nixops.nix exists in {network_dir}")
ValueError: Neither flake.nix nor nixops.nix exists in /home/rebrain
```
from nixpkgs directory:
```
error: writing to file: No space left on device

       … while fetching the input 'path:/home/rebrain/nixpkgs'

       … while evaluating 'call'

       at /nix/store/h7x6j5ap29nnrf09yf39n8dr0vqj9k19-python3-3.9.13-env/lib/python3.9/site-packages/nix/eval-machine-info.nix:12:10:

           11| let
           12|   call = x: if builtins.isFunction x then x args else x;
             |          ^
           13|

       … from call site

       at /nix/store/h7x6j5ap29nnrf09yf39n8dr0vqj9k19-python3-3.9.13-env/lib/python3.9/site-packages/nix/eval-machine-info.nix:36:11:

           35|       ++ optional (flakeUri != null)
           36|         ((call flakeExpr) // { _file = "<${flakeUri}>"; });
             |           ^
           37|

       … while evaluating 'zipAttrs'

       at /nix/store/h7x6j5ap29nnrf09yf39n8dr0vqj9k19-python3-3.9.13-env/lib/python3.9/site-packages/nix/eval-machine-info.nix:17:14:

           16|
           17|   zipAttrs = set: builtins.listToAttrs (
             |              ^
           18|     map (name: { inherit name; value = builtins.catAttrs name set; }) (builtins.concatMap builtins.attrNames set));

       … from call site

       at /nix/store/h7x6j5ap29nnrf09yf39n8dr0vqj9k19-python3-3.9.13-env/lib/python3.9/site-packages/nix/eval-machine-info.nix:38:13:

           37|
           38|   network = zipAttrs networks;
             |             ^
           39|

```
Version 1.7 starts from anywhere normally:
```
/nix/store/xfnix5aknqqlhqr64wbmmy4hvzmyzd0k-python2.7-apache-libcloud-2.8.3/lib/python2.7/site-packages/libcloud/common/google.py:93: CryptographyDeprecationWarning: Python 2 is no longer supported by the Python core team. Support for it is now deprecated in cryptography, and will be removed in the next release.
  from cryptography.hazmat.backends import default_backend
trace: warning: The extraArgs argument to eval-config.nix is deprecated. Please set config._module.args instead.
trace: warning: The extraArgs argument to eval-config.nix is deprecated. Please set config._module.args instead.
trace: warning: The extraArgs argument to eval-config.nix is deprecated. Please set config._module.args instead.
trace: warning: The extraArgs argument to eval-config.nix is deprecated. Please set config._module.args instead.
+------------+------------+-----------------+------+--------------------------------------------------------+------------+
| Deployment | Name       |      Status     | Type | Resource Id                                            | IP address |
+------------+------------+-----------------+------+--------------------------------------------------------+------------+
| work       | vm01-web   | Up / Up-to-date | none | nixops-4bef9dae-734f-11eb-94ab-52cff3c67bdb-vm01-web   |            |
| work       | vm02-mail  | Up / Up-to-date | none | nixops-4bef9dae-734f-11eb-94ab-52cff3c67bdb-vm02-mail  |            |
| work       | vm03-tools | Up / Up-to-date | none | nixops-4bef9dae-734f-11eb-94ab-52cff3c67bdb-vm03-tools |            |
| test       | vm11-tech  | Up / Up-to-date | none | nixops-500ff938-734f-11eb-a56c-52cff3c67bdb-vm11-tech  |            |
+------------+------------+-----------------+------+--------------------------------------------------------+------------+
```
