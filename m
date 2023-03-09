From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.evaluate: fix `evaluate-cli` and add as mainProgram
Date: Thu, 09 Mar 2023 09:08:07 +0000
Message-ID: <219874.r1332301962@nixpkgs.nixlore.dev>
In-Reply-To: <219874@nixpkgs.nixlore.dev>
References: <219874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219874#pullrequestreview-1332301962
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like that we need to propagate `pyarrow`. Upstream issue: https://github.com/huggingface/evaluate/pull/429
```bash
...ew/pr-219874]$ ./results/python310Packages.evaluate/bin/evaluate-cli 
Traceback (most recent call last):
  File "/nix/store/s11hix61xvki9bf58nkyvl120qx69qp0-python3.10-evaluate-0.4.0/bin/.evaluate-cli-wrapped", line 6, in <module>
    from evaluate.commands.evaluate_cli import main
  File "/nix/store/rsmq7n9gxb6xl9sxvw5pk9daj6p6cyqd-python3.11-evaluate-0.4.0/lib/python3.11/site-packages/evaluate/__init__.py", line 29, in <module>
    from .evaluation_suite import EvaluationSuite
  File "/nix/store/rsmq7n9gxb6xl9sxvw5pk9daj6p6cyqd-python3.11-evaluate-0.4.0/lib/python3.11/site-packages/evaluate/evaluation_suite/__init__.py", line 7, in <module>
    from datasets import Dataset, DownloadMode, load_dataset
  File "/nix/store/2lyk5sbi3hjmc0kxdgqg2klbl0ap2agm-python3.11-datasets-2.10.1/lib/python3.11/site-packages/datasets/__init__.py", line 24, in <module>
    import pyarrow
  File "/nix/store/f2f7w6l2dm0ys6403vnq5vwdq07zsxbk-python3.11-pyarrow-11.0.0/lib/python3.11/site-packages/pyarrow/__init__.py", line 65, in <module>
    import pyarrow.lib as _lib
ModuleNotFoundError: No module named 'pyarrow.lib'
```
