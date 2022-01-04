From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] many python3Packages unbreak build on python 3.10
Date: Tue, 04 Jan 2022 04:34:48 +0000
Message-ID: <153432.c1004523296@nixpkgs.nixlore.dev>
In-Reply-To: <153432@nixpkgs.nixlore.dev>
References: <153432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153432#issuecomment-1004523296
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix build ".#python310Packages.poetry"`

fails with
```
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pip-build-hook
Using pipBuildPhase
Using pipShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing pytest-check-hook
Using pytestCheckPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/dri8bqpw4m6r45lcspp13jd57cxj1r84-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tox.ini
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/668k8qzpi72rif5hfwjd3ii423b4wji2-8ddceb7c52b3b1f35412479707fa790e5d60e691.diff
patching file tests/repositories/test_installed_repository.py
Hunk #1 succeeded at 2 (offset -1 lines).
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Executing pipBuildPhase
Creating a wheel...
[33mWARNING: The directory '/homeless-shelter/.cache/pip' or its parent directory is not owned or is not writable by the current user. The cache has been disabled. Check the permissions and owner of that directory. If executing pip with sudo, you should use sudo's -H flag.[0m
Ignoring indexes: https://pypi.org/simple
Created temporary directory: /build/pip-ephem-wheel-cache-9p0vihye
Created temporary directory: /build/pip-req-tracker-aw8ux7_i
Initialized build tracking at /build/pip-req-tracker-aw8ux7_i
Created build tracker: /build/pip-req-tracker-aw8ux7_i
Entered build tracker: /build/pip-req-tracker-aw8ux7_i
Created temporary directory: /build/pip-wheel-l3ua3pvu
Processing /build/source
  Created temporary directory: /build/pip-req-build-e3585flw
[33m  DEPRECATION: A future pip version will change local packages to be built in-place without first copying to a temporary directory. We recommend you use --use-feature=in-tree-build to test your packages with this new behavior before it becomes the default.
   pip 21.3 will remove support for this functionality. You can find discussion regarding this at https://github.com/pypa/pip/issues/7555.[0m
  Added file:///build/source to build tracker '/build/pip-req-tracker-aw8ux7_i'
    Created temporary directory: /build/pip-modern-metadata-4lly7nxf
    Running command /nix/store/w4q36w6pm4kfqr9grdr8y3gf04hwh1j9-python3-3.10.0/bin/python3.10 /nix/store/2h0mylgvbpzigc253ks5p5c6rp4vhgvw-python3.10-pip-21.1.3/lib/python3.10/site-packages/pip/_vendor/pep517/in_process/_in_process.py prepare_metadata_for_build_wheel /build/tmp7grif59e
    Preparing wheel metadata ... [?25l[?25hdone
  Source in /build/pip-req-build-e3585flw has version 1.1.12, which satisfies requirement poetry==1.1.12 from file:///build/source
  Removed poetry==1.1.12 from file:///build/source from build tracker '/build/pip-req-tracker-aw8ux7_i'
Created temporary directory: /build/pip-unpack-4zynrw3_
Building wheels for collected packages: poetry
  Created temporary directory: /build/pip-wheel-lhcl__ot
  Destination directory: /build/pip-wheel-lhcl__ot
  Running command /nix/store/w4q36w6pm4kfqr9grdr8y3gf04hwh1j9-python3-3.10.0/bin/python3.10 /nix/store/2h0mylgvbpzigc253ks5p5c6rp4vhgvw-python3.10-pip-21.1.3/lib/python3.10/site-packages/pip/_vendor/pep517/in_process/_in_process.py build_wheel /build/tmpycct67v0
  Building wheel for poetry (PEP 517) ... [?25l[?25hdone
  Created wheel for poetry: filename=poetry-1.1.12-py2.py3-none-any.whl size=175024 sha256=4e9704a970b6314314d12f6e451c4e13af8947fc7c998b21de9608c9fa2b0f1b
  Stored in directory: /build/pip-ephem-wheel-cache-9p0vihye/wheels/79/4b/9b/fc24941d75fdb959a71ee80195b2c89d6ae9389f9f0f80fb22
Successfully built poetry
Removed build tracker: '/build/pip-req-tracker-aw8ux7_i'
Finished creating a wheel...
Finished executing pipBuildPhase
@nix { "action": "setPhase", "phase": "installPhase" }
installing
Executing pipInstallPhase
/build/source/dist /build/source
Processing ./poetry-1.1.12-py2.py3-none-any.whl
Requirement already satisfied: clikit<0.7.0,>=0.6.2 in /nix/store/nidaj4793l8m8731myqn5bqsf3v7d4k8-python3.10-clikit-0.6.2/lib/python3.10/site-packages (from poetry==1.1.12) (0.6.2)
Requirement already satisfied: html5lib<2.0,>=1.0 in /nix/store/sa4c6zwanqm4ifkvk578h28xx3yw4nak-python3.10-html5lib-1.1/lib/python3.10/site-packages (from poetry==1.1.12) (1.1)
Requirement already satisfied: poetry-core<1.1.0,>=1.0.7 in /nix/store/rficxp3ps4ia1a7q3jcqrv1c3lm4h426-python3.10-poetry-core-1.0.7/lib/python3.10/site-packages (from poetry==1.1.12) (1.0.7)
Requirement already satisfied: cachy<0.4.0,>=0.3.0 in /nix/store/ka274al3ggv1mk1zry8cczfk6p21vxnq-python3.10-cachy-0.3.0/lib/python3.10/site-packages (from poetry==1.1.12) (0.3.0)
Requirement already satisfied: requests<3.0,>=2.18 in /nix/store/by95hwcsgwn1nicgb5dpi148lxxlg1qy-python3.10-requests-2.26.0/lib/python3.10/site-packages (from poetry==1.1.12) (2.26.0)
Requirement already satisfied: requests-toolbelt<0.10.0,>=0.9.1 in /nix/store/crqnhs8bnq9nf9ypfs4jvpg3m93lknnq-python3.10-requests-toolbelt-0.9.1/lib/python3.10/site-packages (from poetry==1.1.12) (0.9.1)
Requirement already satisfied: packaging<21.0,>=20.4 in /nix/store/1yqaxlmj3zd5pry3vywalw69z87j15p7-python3.10-packaging-20.9/lib/python3.10/site-packages (from poetry==1.1.12) (20.9)
Requirement already satisfied: cachecontrol[filecache]<0.13.0,>=0.12.9 in /nix/store/s8200brzk86hpld1n1bip62im7d356i4-python3.10-cachecontrol-0.12.10/lib/python3.10/site-packages (from poetry==1.1.12) (0.12.10)
Requirement already satisfied: pkginfo<2.0,>=1.4 in /nix/store/jjg7i7kg1brq7g5p9rg20vjahb1khryh-python3.10-pkginfo-1.8.2/lib/python3.10/site-packages (from poetry==1.1.12) (1.8.2)
Requirement already satisfied: crashtest<0.4.0,>=0.3.0 in /nix/store/rgyq1fdz64dcmp30sl7is3cxl7h62qqh-python3.10-crashtest-0.3.1/lib/python3.10/site-packages (from poetry==1.1.12) (0.3.1)
Requirement already satisfied: shellingham<2.0,>=1.1 in /nix/store/pgn79nixxmg5dxrzq538hnbpiwx0ynh0-python3.10-shellingham-1.4.0/lib/python3.10/site-packages (from poetry==1.1.12) (1.4.0)
Requirement already satisfied: keyring>=21.2 in /nix/store/5kskhxszgzjywij4almipnwhzqrkahs9-python3.10-keyring-23.4.0/lib/python3.10/site-packages (from poetry==1.1.12) (23.4.0)
Requirement already satisfied: cleo<0.9.0,>=0.8.1 in /nix/store/c64c11v2d8a3nkm5dww3ax3riawqhhz7-python3.10-cleo-0.8.1/lib/python3.10/site-packages (from poetry==1.1.12) (0.8.1)
Requirement already satisfied: virtualenv<21.0.0,>=20.0.26 in /nix/store/2fr5rmakqkj2800vkdf3f393xsy2m853-python3.10-virtualenv-20.10.0/lib/python3.10/site-packages (from poetry==1.1.12) (20.10.0)
Requirement already satisfied: tomlkit<1.0.0,>=0.7.0 in /nix/store/nf39y25yhxvall1snpwj16w5mv28p02h-python3.10-tomlkit-0.7.2/lib/python3.10/site-packages (from poetry==1.1.12) (0.7.2)
Requirement already satisfied: pexpect<5.0.0,>=4.7.0 in /nix/store/9v3q85hhlr7y9xb0r7jpid561y15nf5k-python3.10-pexpect-4.8.0/lib/python3.10/site-packages (from poetry==1.1.12) (4.8.0)
Requirement already satisfied: msgpack>=0.5.2 in /nix/store/7bbklrpzadglayyzxxcmddcjck7iccxq-python3.10-msgpack-1.0.3/lib/python3.10/site-packages (from cachecontrol[filecache]<0.13.0,>=0.12.9->poetry==1.1.12) (1.0.3)
Requirement already satisfied: lockfile>=0.9 in /nix/store/ifs7f80al26hhw5hhfc2y6yl1qkwkyhh-python3.10-lockfile-0.12.2/lib/python3.10/site-packages (from cachecontrol[filecache]<0.13.0,>=0.12.9->poetry==1.1.12) (0.12.2)
Requirement already satisfied: pylev<2.0,>=1.3 in /nix/store/pzl346jklp7mnvgcl312vc2s60adg888-python3.10-pylev-1.4.0/lib/python3.10/site-packages (from clikit<0.7.0,>=0.6.2->poetry==1.1.12) (1.4.0)
Requirement already satisfied: pastel<0.3.0,>=0.2.0 in /nix/store/qnk8y7bjsg530xp2i8yvm0ra65vjvmn8-python3.10-pastel-0.2.1/lib/python3.10/site-packages (from clikit<0.7.0,>=0.6.2->poetry==1.1.12) (0.2.1)
Requirement already satisfied: webencodings in /nix/store/6n1hxck7fgy6v2a6xq2b2b0cryyi1bl0-python3.10-webencodings-0.5.1/lib/python3.10/site-packages (from html5lib<2.0,>=1.0->poetry==1.1.12) (0.5.1)
Requirement already satisfied: six>=1.9 in /nix/store/bcfyk1pck8lv7l127az08ndvv220p1nz-python3.10-six-1.16.0/lib/python3.10/site-packages (from html5lib<2.0,>=1.0->poetry==1.1.12) (1.16.0)
Requirement already satisfied: jeepney>=0.4.2 in /nix/store/p40j684zcjzbrybrgdz5wg6lcdgqr6j3-python3.10-jeepney-0.7.1/lib/python3.10/site-packages (from keyring>=21.2->poetry==1.1.12) (0.7.1)
Requirement already satisfied: importlib-metadata>=3.6 in /nix/store/kvb39lc5r9yqvwyw2rbpisy73vnc9lqg-python3.10-importlib-metadata-4.8.2/lib/python3.10/site-packages (from keyring>=21.2->poetry==1.1.12) (4.8.2)
Requirement already satisfied: SecretStorage>=3.2 in /nix/store/4qv4s9pnsql7n733s552v0fy34k7km6q-python3.10-secretstorage-3.3.1/lib/python3.10/site-packages (from keyring>=21.2->poetry==1.1.12) (3.3.1)
Requirement already satisfied: zipp>=0.5 in /nix/store/ipz155y4r7xfhhfidl2kca2gij85rb7n-python3.10-zipp-3.6.0/lib/python3.10/site-packages (from importlib-metadata>=3.6->keyring>=21.2->poetry==1.1.12) (3.6.0)
Requirement already satisfied: pyparsing>=2.0.2 in /nix/store/0ic3iz40v9d8xxd27g70vxkviifvy0yi-python3.10-pyparsing-2.4.7/lib/python3.10/site-packages (from packaging<21.0,>=20.4->poetry==1.1.12) (2.4.7)
Requirement already satisfied: ptyprocess>=0.5 in /nix/store/qalgpbals2ajcnf844rs6a5ynrwdk76i-python3.10-ptyprocess-0.7.0/lib/python3.10/site-packages (from pexpect<5.0.0,>=4.7.0->poetry==1.1.12) (0.7.0)
Requirement already satisfied: charset-normalizer~=2.0.0 in /nix/store/zqk0gcpb0dnq2xgs0qbg2h6a3a4x9j1q-python3.10-charset-normalizer-2.0.8/lib/python3.10/site-packages (from requests<3.0,>=2.18->poetry==1.1.12) (2.0.8)
Requirement already satisfied: urllib3<1.27,>=1.21.1 in /nix/store/xq7lh4b8nzsg622r78b7wviv1f758cfj-python3.10-urllib3-1.26.7/lib/python3.10/site-packages (from requests<3.0,>=2.18->poetry==1.1.12) (1.26.7)
Requirement already satisfied: idna<4,>=2.5 in /nix/store/bvzqg0ds2wljlif2v2h34qv5s4pnwnib-python3.10-idna-3.3/lib/python3.10/site-packages (from requests<3.0,>=2.18->poetry==1.1.12) (3.3)
Requirement already satisfied: certifi>=2017.4.17 in /nix/store/9rppg3b3h3s8y9dbi7r9wp3phcrzn9vl-python3.10-certifi-2021.10.08/lib/python3.10/site-packages (from requests<3.0,>=2.18->poetry==1.1.12) (2021.10.8)
Requirement already satisfied: cryptography>=2.0 in /nix/store/d7dk6qi7hv0vzmplrnn7yjsnx6i4bznz-python3.10-cryptography-3.4.8/lib/python3.10/site-packages (from SecretStorage>=3.2->keyring>=21.2->poetry==1.1.12) (3.4.8)
Requirement already satisfied: cffi>=1.12 in /nix/store/rsmygasgz68mnlivwnm72xha3y2qx9a0-python3.10-cffi-1.15.0/lib/python3.10/site-packages (from cryptography>=2.0->SecretStorage>=3.2->keyring>=21.2->poetry==1.1.12) (1.15.0)
Requirement already satisfied: pycparser in /nix/store/i68b4r1c5mvnc50d7whmd34ia5hyapbf-python3.10-pycparser-2.21/lib/python3.10/site-packages (from cffi>=1.12->cryptography>=2.0->SecretStorage>=3.2->keyring>=21.2->poetry==1.1.12) (2.21)
Requirement already satisfied: distlib<1,>=0.3.1 in /nix/store/dfhq7wid8w9jgv429nvbh58hibx1jmzr-python3.10-distlib-0.3.3/lib/python3.10/site-packages (from virtualenv<21.0.0,>=20.0.26->poetry==1.1.12) (0.3.3)
Requirement already satisfied: backports.entry-points-selectable>=1.0.4 in /nix/store/kbavgmvg6mia96s0iia40bl2hi4g8j74-python3.10-backports-entry-points-selectable-1.1.0/lib/python3.10/site-packages (from virtualenv<21.0.0,>=20.0.26->poetry==1.1.12) (1.1.0)
Requirement already satisfied: filelock<4,>=3.2 in /nix/store/gvqy2hlclzqsawh8v3w3r7m3zndgc9ql-python3.10-filelock-3.3.0/lib/python3.10/site-packages (from virtualenv<21.0.0,>=20.0.26->poetry==1.1.12) (3.3.0)
Requirement already satisfied: platformdirs<3,>=2 in /nix/store/3pxr4s13k8wrv49x0i54gvwnq2sgy0cq-python3.10-platformdirs-2.4.0/lib/python3.10/site-packages (from virtualenv<21.0.0,>=20.0.26->poetry==1.1.12) (2.4.0)
Installing collected packages: poetry
Successfully installed poetry-1.1.12
/build/source
Finished executing pipInstallPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vciq3qjna0a2fddc4p6my82hv42mall1-python3.10-poetry-1.1.12
strip is /nix/store/7wn7xx8faqirzkvh5iwj26b024jzg09p-gcc-wrapper-10.3.0/bin/strip
stripping (with command strip and flags -S) in /nix/store/vciq3qjna0a2fddc4p6my82hv42mall1-python3.10-poetry-1.1.12/lib  /nix/store/vciq3qjna0a2fddc4p6my82hv42mall1-python3.10-poetry-1.1.12/bin 
patching script interpreter paths in /nix/store/vciq3qjna0a2fddc4p6my82hv42mall1-python3.10-poetry-1.1.12
checking for references to /build/ in /nix/store/vciq3qjna0a2fddc4p6my82hv42mall1-python3.10-poetry-1.1.12...
Rewriting #!/nix/store/w4q36w6pm4kfqr9grdr8y3gf04hwh1j9-python3-3.10.0/bin/python3.10 to #!/nix/store/w4q36w6pm4kfqr9grdr8y3gf04hwh1j9-python3-3.10.0
wrapping `/nix/store/vciq3qjna0a2fddc4p6my82hv42mall1-python3.10-poetry-1.1.12/bin/poetry'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Executing pythonNamespacesHook
Enforcing PEP420 namespace: poetry
removed '/nix/store/vciq3qjna0a2fddc4p6my82hv42mall1-python3.10-poetry-1.1.12/lib/python3.10/site-packages/poetry/__init__.py'
removed '/nix/store/vciq3qjna0a2fddc4p6my82hv42mall1-python3.10-poetry-1.1.12/lib/python3.10/site-packages/poetry/__pycache__/__init__.cpython-310.pyc'
Finished executing pythonNamespacesHook
@nix { "action": "setPhase", "phase": "installCheckPhase" }
running install tests
no Makefile or custom installCheckPhase, doing nothing
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
pytestCheckPhase
Executing pytestCheckPhase
[1m============================= test session starts ==============================[0m
platform linux -- Python 3.10.0, pytest-6.2.5, py-1.11.0, pluggy-1.0.0
rootdir: /build/source
plugins: mock-3.6.1, cov-2.12.1
[1mcollecting ... [0m[1m
collecting 181 items                                                           [0m[1m
collecting 542 items                                                           [0m[1m
collected 663 items / 207 deselected / 456 selected                            [0m

tests/test_factory.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                                     [  3%][0m
tests/config/test_config.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                                      [  4%][0m
tests/console/commands/test_about.py [32m.[0m[33m                                   [  4%][0m
tests/console/commands/test_add.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m [ 12%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                                                              [ 15%][0m
tests/console/commands/test_cache.py [32m.[0m[32m.[0m[33m                                  [ 15%][0m
tests/console/commands/test_check.py [32m.[0m[32m.[0m[33m                                  [ 16%][0m
tests/console/commands/test_config.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                         [ 18%][0m
tests/console/commands/test_export.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                               [ 19%][0m
tests/console/commands/test_init.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                      [ 22%][0m
tests/console/commands/test_publish.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                              [ 23%][0m
tests/console/commands/test_run.py [32m.[0m[33m                                     [ 23%][0m
tests/console/commands/test_search.py [32m.[0m[33m                                  [ 23%][0m
tests/console/commands/test_show.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                     [ 27%][0m
tests/console/commands/test_version.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m           [ 32%][0m
tests/console/commands/debug/test_resolve.py [32m.[0m[32m.[0m[33m                          [ 32%][0m
tests/console/commands/env/test_info.py [32m.[0m[32m.[0m[33m                               [ 33%][0m
tests/console/commands/env/test_list.py [32m.[0m[32m.[0m[32m.[0m[33m                              [ 33%][0m
tests/console/commands/env/test_remove.py [32m.[0m[32m.[0m[33m                             [ 34%][0m
tests/console/commands/env/test_use.py [32m.[0m[32m.[0m[32m.[0m[33m                               [ 35%][0m
tests/console/commands/self/test_update.py [32m.[0m[32m.[0m[33m                            [ 35%][0m
tests/inspection/test_info.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[32m.[0m[32m.[0m[31mF[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                        [ 39%][0m
tests/installation/test_authenticator.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m               [ 43%][0m
tests/installation/test_chef.py [32m.[0m[32m.[0m[32m.[0m[31m                                      [ 44%][0m
tests/installation/test_chooser.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                          [ 46%][0m
tests/installation/test_installer.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m   [ 53%][0m
tests/installation/test_installer_old.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m [ 60%]
[0m[32m.[0m[31m                                                                        [ 60%][0m
tests/installation/test_pip_installer.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                           [ 62%][0m
tests/masonry/builders/test_editable_builder.py [32m.[0m[32m.[0m[32m.[0m[31m                      [ 62%][0m
tests/mixology/solutions/solutions/test_python_requirement_solution.py [32m.[0m[31m [ 62%]
[0m[31m                                                                         [ 62%][0m
tests/publishing/test_publisher.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                              [ 64%][0m
tests/puzzle/test_provider.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                             [ 67%][0m
tests/repositories/test_legacy_repository.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m      [ 72%][0m
tests/repositories/test_pool.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                                  [ 74%][0m
tests/repositories/test_pypi_repository.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                [ 77%][0m
tests/utils/test_env.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m            [ 85%][0m
tests/utils/test_env_site.py [32m.[0m[32m.[0m[31m                                          [ 85%][0m
tests/utils/test_exporter.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m               [ 92%][0m
tests/utils/test_extras.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                                       [ 93%][0m
tests/utils/test_helpers.py [32m.[0m[32m.[0m[32m.[0m[31m                                          [ 94%][0m
tests/utils/test_password_manager.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                     [ 97%][0m
tests/utils/test_patterns.py [32m.[0m[32m.[0m[31m                                          [ 98%][0m
tests/utils/test_setup_reader.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                               [100%][0m

=================================== FAILURES ===================================
[31m[1m_____________________ test_info_setup_complex_pep517_error _____________________[0m

mocker = <pytest_mock.plugin.MockerFixture object at 0x7ffff236b1f0>
demo_setup_complex = PosixPath('/build/pytest-of-nixbld/pytest-0/test_info_setup_complex_pep5170')

    def test_info_setup_complex_pep517_error(mocker, demo_setup_complex):
>       mocker.patch(
            "poetry.utils.env.VirtualEnv.run",
            auto_spec=True,
            side_effect=EnvCommandError(CalledProcessError(1, "mock", output="mock")),
        )

[1m[31mtests/inspection/test_info.py[0m:191: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
[1m[31m/nix/store/2cjf7n5g64v1nnh0dlbxw345xipcdmpw-python3.10-pytest-mock-3.6.1/lib/python3.10/site-packages/pytest_mock/plugin.py[0m:374: in __call__
    return self._start_patch(
[1m[31m/nix/store/2cjf7n5g64v1nnh0dlbxw345xipcdmpw-python3.10-pytest-mock-3.6.1/lib/python3.10/site-packages/pytest_mock/plugin.py[0m:182: in _start_patch
    p = mock_func(*args, **kwargs)
[1m[31m/nix/store/w4q36w6pm4kfqr9grdr8y3gf04hwh1j9-python3-3.10.0/lib/python3.10/unittest/mock.py[0m:1767: in patch
    return _patch(
[1m[31m/nix/store/w4q36w6pm4kfqr9grdr8y3gf04hwh1j9-python3-3.10.0/lib/python3.10/unittest/mock.py[0m:1286: in __init__
    _check_spec_arg_typos(kwargs)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

kwargs_to_check = {'auto_spec': True, 'side_effect': EnvCommandError('Command mock errored with the following return code 1, and output: \nmock')}

    def _check_spec_arg_typos(kwargs_to_check):
        typos = ("autospect", "auto_spec", "set_spec")
        for typo in typos:
            if typo in kwargs_to_check:
>               raise RuntimeError(
                    f"{typo!r} might be a typo; use unsafe=True if this is intended"
                )
[1m[31mE               RuntimeError: 'auto_spec' might be a typo; use unsafe=True if this is intended[0m

[1m[31m/nix/store/w4q36w6pm4kfqr9grdr8y3gf04hwh1j9-python3-3.10.0/lib/python3.10/unittest/mock.py[0m:1262: RuntimeError
[33m=============================== warnings summary ===============================[0m
../../nix/store/y3vgfn0vv8r053ivvmamzsz0z2kzj6nj-python3.10-redis-3.5.3/lib/python3.10/site-packages/redis/connection.py:2
  /nix/store/y3vgfn0vv8r053ivvmamzsz0z2kzj6nj-python3.10-redis-3.5.3/lib/python3.10/site-packages/redis/connection.py:2: DeprecationWarning: The distutils package is deprecated and slated for removal in Python 3.12. Use setuptools or check PEP 632 for potential alternatives
    from distutils.version import StrictVersion

tests/helpers.py:139
  /build/source/tests/helpers.py:139: PytestCollectionWarning: cannot collect test class 'TestApplication' because it has a __init__ constructor (from: tests/console/commands/test_init.py)
    class TestApplication(Application):

tests/console/commands/test_publish.py::test_publish_returns_non_zero_code_for_connection_errors
tests/console/commands/test_publish.py::test_publish_returns_non_zero_code_for_connection_errors
tests/console/commands/test_publish.py::test_publish_dry_run
tests/console/commands/test_publish.py::test_publish_dry_run
  /build/source/poetry/publishing/uploader.py:62: DeprecationWarning: Using 'method_whitelist' with Retry is deprecated and will be removed in v2.0. Use 'allowed_methods' instead
    retry = util.Retry(

tests/console/commands/test_publish.py::test_publish_returns_non_zero_code_for_connection_errors
  /nix/store/km2dg715wf31dq8vafdaplwlnh8jnqzy-python3.10-pytest-6.2.5/lib/python3.10/site-packages/_pytest/threadexception.py:75: PytestUnhandledThreadExceptionWarning: Exception in thread Thread-1 (fill_filekind)
  
  Traceback (most recent call last):
    File "/nix/store/w4q36w6pm4kfqr9grdr8y3gf04hwh1j9-python3-3.10.0/lib/python3.10/threading.py", line 1009, in _bootstrap_inner
      self.run()
    File "/nix/store/w4q36w6pm4kfqr9grdr8y3gf04hwh1j9-python3-3.10.0/lib/python3.10/threading.py", line 946, in run
      self._target(*self._args, **self._kwargs)
    File "/nix/store/6srmmr537iid47a5ydkj8bb3d73jmm9l-python3.10-httpretty-1.1.4/lib/python3.10/site-packages/httpretty/core.py", line 1097, in fill_filekind
      status, headers, self.body = self.callable_body(self.request, self.info.full_url(), headers)
    File "/build/source/tests/console/commands/test_publish.py", line 35, in request_callback
      raise requests.ConnectionError()
  requests.exceptions.ConnectionError
  
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

tests/installation/test_authenticator.py::test_authenticator_request_retries_on_exception
  /nix/store/km2dg715wf31dq8vafdaplwlnh8jnqzy-python3.10-pytest-6.2.5/lib/python3.10/site-packages/_pytest/threadexception.py:75: PytestUnhandledThreadExceptionWarning: Exception in thread Thread-48 (fill_filekind)
  
  Traceback (most recent call last):
    File "/nix/store/w4q36w6pm4kfqr9grdr8y3gf04hwh1j9-python3-3.10.0/lib/python3.10/threading.py", line 1009, in _bootstrap_inner
      self.run()
    File "/nix/store/w4q36w6pm4kfqr9grdr8y3gf04hwh1j9-python3-3.10.0/lib/python3.10/threading.py", line 946, in run
      self._target(*self._args, **self._kwargs)
    File "/nix/store/6srmmr537iid47a5ydkj8bb3d73jmm9l-python3.10-httpretty-1.1.4/lib/python3.10/site-packages/httpretty/core.py", line 1097, in fill_filekind
      status, headers, self.body = self.callable_body(self.request, self.info.full_url(), headers)
    File "/build/source/tests/installation/test_authenticator.py", line 130, in callback
      raise requests.exceptions.ConnectionError("Disconnected")
  requests.exceptions.ConnectionError: Disconnected
  
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

tests/installation/test_authenticator.py::test_authenticator_request_raises_exception_when_attempts_exhausted
  /nix/store/km2dg715wf31dq8vafdaplwlnh8jnqzy-python3.10-pytest-6.2.5/lib/python3.10/site-packages/_pytest/threadexception.py:75: PytestUnhandledThreadExceptionWarning: Exception in thread Thread-55 (fill_filekind)
  
  Traceback (most recent call last):
    File "/nix/store/w4q36w6pm4kfqr9grdr8y3gf04hwh1j9-python3-3.10.0/lib/python3.10/threading.py", line 1009, in _bootstrap_inner
      self.run()
    File "/nix/store/w4q36w6pm4kfqr9grdr8y3gf04hwh1j9-python3-3.10.0/lib/python3.10/threading.py", line 946, in run
      self._target(*self._args, **self._kwargs)
    File "/nix/store/6srmmr537iid47a5ydkj8bb3d73jmm9l-python3.10-httpretty-1.1.4/lib/python3.10/site-packages/httpretty/core.py", line 1097, in fill_filekind
      status, headers, self.body = self.callable_body(self.request, self.info.full_url(), headers)
    File "/build/source/tests/installation/test_authenticator.py", line 148, in callback
      raise requests.exceptions.ConnectionError(str(uuid.uuid4()))
  requests.exceptions.ConnectionError: 203ceb74-f748-42fd-ade0-b690894c2e52
  
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/warnings.html
=========================== short test summary info ============================
FAILED tests/inspection/test_info.py::test_info_setup_complex_pep517_error - ...
[31m==== [31m[1m1 failed[0m, [32m454 passed[0m, [33m1 skipped[0m, [33m207 deselected[0m, [33m9 warnings[0m[31m in 54.80s[0m[31m =====[0m
```
