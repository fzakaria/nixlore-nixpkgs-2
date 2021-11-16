From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chia: 1.2.10 -> 1.2.11
Date: Tue, 16 Nov 2021 18:25:08 +0000
Message-ID: <144733.c970549070@nixpkgs.nixlore.dev>
In-Reply-To: <144733@nixpkgs.nixlore.dev>
References: <144733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144733#issuecomment-970549070
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not WOMM, I reproduced it. It seems to only occur on `nixpkgs-review`, which I could not use from where I was previously. What I think could be a lead is that we both are hitting `/nix/store/1ycs97r0nwa88i1zv88hs3y4nxs3m0nh-python3.8-clvm_rs-0.1.15`: a 3.8 path in a 3.9 derivation. Investigating...

trace
```
Traceback (most recent call last):
  File "/nix/store/qxxayh3283jphkkvfdnz6awgybv8y9kw-chia-1.2.11/bin/.chia-wrapped", line 6, in <module>
    from chia.cmds.chia import main
  File "/nix/store/qxxayh3283jphkkvfdnz6awgybv8y9kw-chia-1.2.11/lib/python3.9/site-packages/chia/cmds/chia.py", line 17, in <module>
    from chia.cmds.plotters import plotters_cmd
  File "/nix/store/qxxayh3283jphkkvfdnz6awgybv8y9kw-chia-1.2.11/lib/python3.9/site-packages/chia/cmds/plotters.py", line 2, in <module>
    from chia.plotters.plotters import call_plotters
  File "/nix/store/qxxayh3283jphkkvfdnz6awgybv8y9kw-chia-1.2.11/lib/python3.9/site-packages/chia/plotters/plotters.py", line 5, in <module>
    from chia.plotters.bladebit import get_bladebit_install_info, plot_bladebit
  File "/nix/store/qxxayh3283jphkkvfdnz6awgybv8y9kw-chia-1.2.11/lib/python3.9/site-packages/chia/plotters/bladebit.py", line 10, in <module>
    from chia.plotting.create_plots import resolve_plot_keys
  File "/nix/store/qxxayh3283jphkkvfdnz6awgybv8y9kw-chia-1.2.11/lib/python3.9/site-packages/chia/plotting/create_plots.py", line 10, in <module>
    from chia.daemon.keychain_proxy import KeychainProxy, connect_to_keychain_and_validate, wrap_local_keychain
  File "/nix/store/qxxayh3283jphkkvfdnz6awgybv8y9kw-chia-1.2.11/lib/python3.9/site-packages/chia/daemon/keychain_proxy.py", line 5, in <module>
    from chia.cmds.init_funcs import check_keys
  File "/nix/store/qxxayh3283jphkkvfdnz6awgybv8y9kw-chia-1.2.11/lib/python3.9/site-packages/chia/cmds/init_funcs.py", line 9, in <module>
    from chia.consensus.coinbase import create_puzzlehash_for_pk
  File "/nix/store/qxxayh3283jphkkvfdnz6awgybv8y9kw-chia-1.2.11/lib/python3.9/site-packages/chia/consensus/coinbase.py", line 6, in <module>
    from chia.wallet.puzzles.p2_delegated_puzzle_or_hidden_puzzle import puzzle_for_pk
  File "/nix/store/qxxayh3283jphkkvfdnz6awgybv8y9kw-chia-1.2.11/lib/python3.9/site-packages/chia/wallet/puzzles/p2_delegated_puzzle_or_hidden_puzzle.py", line 22, in <module>
    from chia.types.blockchain_format.program import Program
  File "/nix/store/qxxayh3283jphkkvfdnz6awgybv8y9kw-chia-1.2.11/lib/python3.9/site-packages/chia/types/blockchain_format/program.py", line 10, in <module>
    from clvm_rs import STRICT_MODE, deserialize_and_run_program2, serialized_length, run_generator
  File "/nix/store/1ycs97r0nwa88i1zv88hs3y4nxs3m0nh-python3.8-clvm_rs-0.1.15/lib/python3.8/site-packages/clvm_rs/__init__.py", line 1, in <module>
    from .clvm_rs import *
ModuleNotFoundError: No module named 'clvm_rs.clvm_rs'
```
