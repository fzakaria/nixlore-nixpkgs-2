From: "JoeDupuis" <JoeDupuis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Clash between awscli2 and aws-sam-cli's botocore
Date: Tue, 05 Jan 2021 21:12:51 +0000
Message-ID: <108516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108516
X-GitHub-Login: JoeDupuis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
There is a clash with the version  of awscli2 and aws-sam-cli
Depending on the order they are loaded in the environment awscli2 won't run.

It looks like both will load a version of botocore on the path and one version is not compatible with the other.

botocore seems is not a direct dependency of aws-sam-cli, but a sub-dependency.

Still investigating for more details.

**To Reproduce**
`nix-shell -p aws-sam-cli awscli2 --run "aws --version"`
Will output :
```
Traceback (most recent call last):
  File "/nix/store/d0kb0gnkzzxmd307a90wdxvpdnqyv23m-awscli2-2.0.54/bin/.aws-wrapped", line 28, in <module>
    sys.exit(main())
  File "/nix/store/d0kb0gnkzzxmd307a90wdxvpdnqyv23m-awscli2-2.0.54/bin/.aws-wrapped", line 24, in main
    return awscli.clidriver.main()
  File "/nix/store/d0kb0gnkzzxmd307a90wdxvpdnqyv23m-awscli2-2.0.54/lib/python3.8/site-packages/awscli/clidriver.py", line 94, in main
    driver = create_clidriver()
  File "/nix/store/d0kb0gnkzzxmd307a90wdxvpdnqyv23m-awscli2-2.0.54/lib/python3.8/site-packages/awscli/clidriver.py", line 103, in create_clidriver
    load_plugins(session.full_config.get('plugins', {}),
  File "/nix/store/d0kb0gnkzzxmd307a90wdxvpdnqyv23m-awscli2-2.0.54/lib/python3.8/site-packages/awscli/plugin.py", line 48, in load_plugins
    _load_plugins(BUILTIN_PLUGINS, event_hooks)
  File "/nix/store/d0kb0gnkzzxmd307a90wdxvpdnqyv23m-awscli2-2.0.54/lib/python3.8/site-packages/awscli/plugin.py", line 62, in _load_plugins
    modules = _import_plugins(plugin_mapping)
  File "/nix/store/d0kb0gnkzzxmd307a90wdxvpdnqyv23m-awscli2-2.0.54/lib/python3.8/site-packages/awscli/plugin.py", line 76, in _import_plugins
    module = __import__(path, fromlist=[module])
  File "/nix/store/d0kb0gnkzzxmd307a90wdxvpdnqyv23m-awscli2-2.0.54/lib/python3.8/site-packages/awscli/handlers.py", line 43, in <module>
    from awscli.customizations.configure.configure import register_configure_cmd
  File "/nix/store/d0kb0gnkzzxmd307a90wdxvpdnqyv23m-awscli2-2.0.54/lib/python3.8/site-packages/awscli/customizations/configure/configure.py", line 27, in <module>
    from awscli.customizations.configure.sso import ConfigureSSOCommand
  File "/nix/store/d0kb0gnkzzxmd307a90wdxvpdnqyv23m-awscli2-2.0.54/lib/python3.8/site-packages/awscli/customizations/configure/sso.py", line 32, in <module>
    from awscli.customizations.sso.utils import do_sso_login
  File "/nix/store/d0kb0gnkzzxmd307a90wdxvpdnqyv23m-awscli2-2.0.54/lib/python3.8/site-packages/awscli/customizations/sso/__init__.py", line 17, in <module>
    from awscli.customizations.sso.login import LoginCommand
  File "/nix/store/d0kb0gnkzzxmd307a90wdxvpdnqyv23m-awscli2-2.0.54/lib/python3.8/site-packages/awscli/customizations/sso/login.py", line 14, in <module>
    from awscli.customizations.sso.utils import do_sso_login
  File "/nix/store/d0kb0gnkzzxmd307a90wdxvpdnqyv23m-awscli2-2.0.54/lib/python3.8/site-packages/awscli/customizations/sso/utils.py", line 17, in <module>
    from botocore.utils import SSOTokenFetcher
ImportError: cannot import name 'SSOTokenFetcher' from 'botocore.utils' (/nix/store/db2y4ykpmvakq0nlxyn1d8iy89k8zmqx-python3.8-botocore-1.18.9/lib/python3.8/site-packages/botocore/utils.py)
```
**Expected behavior**
Flipping the order:
` nix-shell -p awscli2 aws-sam-cli --run "aws --version"`
output the version.

SAM cli works in both case.

**Additional context**
I tested with various nixpkgs on unstable on osx. I can't test the latest unstable on osx yet.
I'll test it on linux later tonight if I don't find the fix.

**Notify maintainers**

aws-sam-cli:
@andreabedini
@lo1tuma

awscli2:
@bhipple
@davegallant

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

I ran with:
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.7`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.8`
 - channels(joe.dupuis): `"nixpkgs-21.03pre249162.1dc37370c48, darwin"`
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - nixpkgs: `/Users/joe.dupuis/.nix-defexpr/channels/nixpkgs
```
and this pin:
`https://github.com/nixos/nixpkgs/archive/bdbcfb436060f46409a585c78335b1f75646695b.tar.gz`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - awscli2
  - aws-sam-cli 
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108516
