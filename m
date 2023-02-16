From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_12: 12.0.0 -> 12.0.1
Date: Thu, 16 Feb 2023 22:10:28 +0000
Message-ID: <215229.c1433784145@nixpkgs.nixlore.dev>
In-Reply-To: <215229@nixpkgs.nixlore.dev>
References: <215229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215229#issuecomment-1433784145
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python310Packages.dm-sonnet` fails due to an unrelated error in the test suite of dependency `python310Packages.apache-beam`.
```bash
$ nix build nixpkgs/master#python310Packages.dm-sonnet --cores 1 -j 1 -L
...
python3.10-apache-beam> Executing pipInstallPhase
python3.10-apache-beam> /tmp/nix-shell.mYjVYj/nix-build-python3.10-apache-beam-2.44.0.drv-0/source/sdks/python/dist /tmp/nix-shell.mYjVYj/nix-build-python3.10-apache-beam-2.44.0.drv-0/source/sdks/python
python3.10-apache-beam> Processing ./apache_beam-2.44.0-cp310-cp310-linux_x86_64.whl
python3.10-apache-beam> Requirement already satisfied: cloudpickle~=2.2.0 in /nix/store/nlxmdgwzy5dc9bjj4mzbm37kjbb8vmaj-python3.10-cloudpickle-2.2.0/lib/python3.10/site-packages (from apache-beam==2.44.0) (2.2.0)
python3.10-apache-beam> Requirement already satisfied: httplib2 in /nix/store/60xixawdl2pszdhrv4l500w8ngzs0jxr-python3.10-httplib2-0.21.0/lib/python3.10/site-packages (from apache-beam==2.44.0) (0.21.0)
python3.10-apache-beam> Requirement already satisfied: regex>=2020.6.8 in /nix/store/frg8yggd7dkyxny1bxzw7i34byqf77dk-python3.10-regex-2022.10.31/lib/python3.10/site-packages (from apache-beam==2.44.0) (2022.10.31)
python3.10-apache-beam> Requirement already satisfied: typing-extensions>=3.7.0 in /nix/store/9mg6pdlxahp4c0pimbxw5zp517hv06sl-python3.10-typing-extensions-4.4.0/lib/python3.10/site-packages (from apache-beam==2.44.0) (4.4.0)
python3.10-apache-beam> Requirement already satisfied: fasteners<1.0,>=0.3 in /nix/store/53h7hm7abal2d85glzlylfqyps3l5nmx-python3.10-fasteners-0.18/lib/python3.10/site-packages (from apache-beam==2.44.0) (0.18)
python3.10-apache-beam> ERROR: Could not find a version that satisfies the requirement pyarrow<10.0.0,>=0.15.1 (from apache-beam) (from versions: none)
python3.10-apache-beam> ERROR: No matching distribution found for pyarrow<10.0.0,>=0.15.1
python3.10-apache-beam> 
error: builder for '/nix/store/l35gg3f9pjmc3rnd8ci5ibckyvgxa1g9-python3.10-apache-beam-2.44.0.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/ksr8pdyqs2wz9m68fw4kx224055bvyvw-python3.10-tensorflow-datasets-4.8.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4hl6kbx5ii24m37gn85dv5905yyc7ks6-python3.10-dm-sonnet-2.0.0.drv' failed to build
```
