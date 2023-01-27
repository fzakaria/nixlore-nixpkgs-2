From: "padhia" <padhia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Snakemake fails with a Python exception every time
Date: Fri, 27 Jan 2023 21:47:26 +0000
Message-ID: <213024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213024
X-GitHub-Login: padhia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. create a simple Snakefile such as shown below
```
rule hello:
   shell:
      "echo hello world"
```
2. run `snakemake -c1`
3. the command fails with (truncated) exception message as shown below

### Expected behavior
The command does not fail with an exception

### Screenshots
```
Building DAG of jobs...
Using shell: /run/current-system/sw/bin/bash
Provided cores: 1 (use --cores to define parallelism)
Rules claiming more threads will be scaled down.
Traceback (most recent call last):
  File "/nix/store/zmdsxz4zq1b8z54vm7jr0qrn7g0xriri-snakemake-7.14.2/lib/python3.10/site-packages/snakemake/__init__.py", line 730, in snakemake
    success = workflow.execute(
  File "/nix/store/zmdsxz4zq1b8z54vm7jr0qrn7g0xriri-snakemake-7.14.2/lib/python3.10/site-packages/snakemake/workflow.py", line 1029, in execute
    logger.run_info("\n".join(dag.stats()))
  File "/nix/store/zmdsxz4zq1b8z54vm7jr0qrn7g0xriri-snakemake-7.14.2/lib/python3.10/site-packages/snakemake/dag.py", line 2414, in stats
    yield tabulate(rows, headers="keys")
  File "/nix/store/l4d4nf5sbk4n22lw80i4sj34wkvib1fi-python3.10-tabulate-0.9.0/lib/python3.10/site-packages/tabulate/__init__.py", line 2048, in tabulate
    list_of_lists, headers = _normalize_tabular_data(
  File "/nix/store/l4d4nf5sbk4n22lw80i4sj34wkvib1fi-python3.10-tabulate-0.9.0/lib/python3.10/site-packages/tabulate/__init__.py", line 1471, in _normalize_tabular_data
    rows = list(map(lambda r: r if _is_separating_line(r) else list(r), rows))
  File "/nix/store/l4d4nf5sbk4n22lw80i4sj34wkvib1fi-python3.10-tabulate-0.9.0/lib/python3.10/site-packages/tabulate/__init__.py", line 1471, in <lambda>
    rows = list(map(lambda r: r if _is_separating_line(r) else list(r), rows))
  File "/nix/store/l4d4nf5sbk4n22lw80i4sj34wkvib1fi-python3.10-tabulate-0.9.0/lib/python3.10/site-packages/tabulate/__init__.py", line 107, in _is_separating_line
    (len(row) >= 1 and row[0] == SEPARATING_LINE)
  File "/nix/store/zmdsxz4zq1b8z54vm7jr0qrn7g0xriri-snakemake-7.14.2/lib/python3.10/site-packages/snakemake/rules.py", line 1222, in __eq__
    return self.name == other.name and self.output == other.output
AttributeError: 'str' object has no attribute 'name'
```
### Additional context
This is a known issue that has been fixed in the recent versions of Snakemake

https://github.com/snakemake/snakemake/issues/1899

### Notify maintainers
@Helkafen  @renatoGarcia  @veprbl

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.88, NixOS, 23.05 (Stoat), 23.05.20230119.d7705c0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(xxxxxx): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/213024
