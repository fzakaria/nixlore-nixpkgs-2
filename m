From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nextflow : fails to query SGE queue
Date: Thu, 22 Sep 2022 07:53:39 +0000
Message-ID: <192396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192396
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Using the executable package by nextflow, querying the queue in SGE results in `invalid status line: squeue: error: Invalid user: ?`.

See also nextflow-io/nextflow#1644.
This occurs on our cluster so I’m not sure it’s reproductible.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Starts an SGE job using nextflow that runs in more than a few seconds. 
2. Look into `~/.nextflow.log`
3. The job is considered by Nextflow as
``` Process PrepareGenome:BWAIndexGenome (1) terminated for an unknown reason -- Likely it has been terminated by the external system even though it’s still running. ```


### Expected behavior
A normal execution without errors.

### Additional context
As a hack, I used the nextflow script instead of the nextflow executable. 
```url = "https://github.com/nextflow-io/nextflow/releases/download/v${version}/nextflow";```
The script does its own install so I’m aware that it is against Nix philosophy.
Another alternative would be to compile from source but nextflow uses gradle.

### Notify maintainers
@Etjean 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.0-348.el8.0.2.x86_64, Rocky Linux, 8.5 (Green Obsidian), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `""`
 - channels(1565): `"nixpkgs"`
 - channels(1629): `"nixpkgs-22.05"`
 - channels(1696): `"nixpkgs"`
 - channels(1038): `"nixpkgs"`
 - nixpkgs: `/Home/Users/apraga/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/192396
