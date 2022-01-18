From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove libraries relying on `use_2to3`
Date: Tue, 18 Jan 2022 20:17:11 +0000
Message-ID: <155516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155516
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`use_2to3` was an automatic translation feature provided by setuptoos to convert python2 to python3 by running 2to3 during the build phase. Projects using it are in fact python2 projects and are mostly unmaintained and should be removed.

The feature itself was removed from setuptools in version 58, which is currently on python-unstable.

## Affected packages and their direct dependencies.

https://hydra.nixos.org/eval/1738807?filter=python39&compare=1738720&full=#tabs-now-fail

Check when removed or fixed.

- [x] `anyjso`
    - [x] `python.pkgs.carrot`
- [x] `deap`
    - [ ] `python.pkgs.sklearn-deap`
- [x] `demjson` (https://hydra.nixos.org/build/164886968/nixlog/1)
    - ~~`nixops`~~
- [x] `hdlparse` (https://hydra.nixos.org/build/164903277/nixlog/1)
- [x] `ipy`
- [x] `jsmin`
- [x] `keepalive` (https://hydra.nixos.org/build/164889231/nixlog/1)
    - [ ] `python.pkgs.sparqlwrapper`
- [x] `parameterizedtestcase` (https://hydra.nixos.org/build/164898488/nixlog/1)
    - [x] `python.pkgs.smart-open`
- [x] `parse-type` (https://hydra.nixos.org/build/164887997/nixlog/1)
    - [x] `python.pkgs.behave`
    - [x] `python.pkgs.pytest-bdd`
    - [x] `python.pkgs.radish-bdd`
    - [x] `python.pkgs.python-docx`
- [x] `pyvcf` @scalavision 
- [x] `pycallgraph` (https://hydra.nixos.org/build/164891698/nixlog/1)
- [x] `nose`
- [x] `nose-cover`
- [x] `s3bro`
- [x] `suds-jurko` (https://hydra.nixos.org/build/164902920/nixlog/1)
    - [ ] `jira_cli`
    - [x] `python.pkgs.suseapi`
    - [x] `python.pkgstransip`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155516
