From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: semgrep fails to build on nixos-unstable
Date: Thu, 25 Aug 2022 18:24:26 +0000
Message-ID: <188310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188310
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

> ERROR: Could not find a version that satisfies the requirement attrs~=21.3 (from semgrep) (from versions: none)
> ERROR: No matching distribution found for attrs~=21.3

### Steps To Reproduce

`% nix-build /nix/store/j2xkqpjqqljsgm603xwqiappjhr2g875-semgrep-0.108.0.drv`
```
this derivation will be built:
  /nix/store/j2xkqpjqqljsgm603xwqiappjhr2g875-semgrep-0.108.0.drv
building '/nix/store/j2xkqpjqqljsgm603xwqiappjhr2g875-semgrep-0.108.0.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing setuptools-check-hook
Using setuptoolsCheckPhase
Sourcing pytest-check-hook
Using pytestCheckPhase
Removing setuptoolsCheckPhase
unpacking sources
unpacking source archive /nix/store/hl5bqx6jhkzslhgssiswgw3sf8jrp4cz-source/cli
source root is cli
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file cli/tests/unit/test_yaml_parsing.py
patching sources
substituteStream(): WARNING: pattern 'jsonschema~=3.2' doesn't match anything in file 'setup.py'
configuring
no configure script, doing nothing
building
Executing setuptoolsBuildPhase
running bdist_wheel
running build
running build_py
creating build
creating build/lib
creating build/lib/semgrep
copying src/semgrep/verbose_logging.py -> build/lib/semgrep
copying src/semgrep/types.py -> build/lib/semgrep
copying src/semgrep/test.py -> build/lib/semgrep
copying src/semgrep/terminal.py -> build/lib/semgrep
copying src/semgrep/settings.py -> build/lib/semgrep
copying src/semgrep/semgrep_types.py -> build/lib/semgrep
copying src/semgrep/semgrep_core.py -> build/lib/semgrep
copying src/semgrep/rule_lang.py -> build/lib/semgrep
copying src/semgrep/project.py -> build/lib/semgrep
copying src/semgrep/profiling.py -> build/lib/semgrep
copying src/semgrep/profile_manager.py -> build/lib/semgrep
copying src/semgrep/output_from_core.py -> build/lib/semgrep
copying src/semgrep/notifications.py -> build/lib/semgrep
copying src/semgrep/nosemgrep.py -> build/lib/semgrep
copying src/semgrep/job_postings.py -> build/lib/semgrep
copying src/semgrep/ignores.py -> build/lib/semgrep
copying src/semgrep/error.py -> build/lib/semgrep
copying src/semgrep/dump_ast.py -> build/lib/semgrep
copying src/semgrep/default_group.py -> build/lib/semgrep
copying src/semgrep/config_resolver.py -> build/lib/semgrep
copying src/semgrep/bytesize.py -> build/lib/semgrep
copying src/semgrep/util.py -> build/lib/semgrep
copying src/semgrep/target_manager.py -> build/lib/semgrep
copying src/semgrep/state.py -> build/lib/semgrep
copying src/semgrep/semgrep_main.py -> build/lib/semgrep
copying src/semgrep/rule_match.py -> build/lib/semgrep
copying src/semgrep/rule.py -> build/lib/semgrep
copying src/semgrep/parsing_data.py -> build/lib/semgrep
copying src/semgrep/output.py -> build/lib/semgrep
copying src/semgrep/metrics.py -> build/lib/semgrep
copying src/semgrep/meta.py -> build/lib/semgrep
copying src/semgrep/join_rule.py -> build/lib/semgrep
copying src/semgrep/git.py -> build/lib/semgrep
copying src/semgrep/error_handler.py -> build/lib/semgrep
copying src/semgrep/env.py -> build/lib/semgrep
copying src/semgrep/dependency_aware_rule.py -> build/lib/semgrep
copying src/semgrep/core_runner.py -> build/lib/semgrep
copying src/semgrep/core_output.py -> build/lib/semgrep
copying src/semgrep/constants.py -> build/lib/semgrep
copying src/semgrep/cli.py -> build/lib/semgrep
copying src/semgrep/autofix.py -> build/lib/semgrep
copying src/semgrep/__main__.py -> build/lib/semgrep
copying src/semgrep/__init__.py -> build/lib/semgrep
creating build/lib/semdep
copying src/semdep/models.py -> build/lib/semdep
copying src/semdep/__init__.py -> build/lib/semdep
copying src/semdep/parse_lockfile.py -> build/lib/semdep
copying src/semdep/package_restrictions.py -> build/lib/semdep
copying src/semdep/find_lockfiles.py -> build/lib/semdep
creating build/lib/semgrep/semgrep_interfaces
copying src/semgrep/semgrep_interfaces/semgrep_output_v0.py -> build/lib/semgrep/semgrep_interfaces
copying src/semgrep/semgrep_interfaces/__init__.py -> build/lib/semgrep/semgrep_interfaces
creating build/lib/semgrep/lsp
copying src/semgrep/lsp/__init__.py -> build/lib/semgrep/lsp
copying src/semgrep/lsp/run_semgrep.py -> build/lib/semgrep/lsp
copying src/semgrep/lsp/metrics.py -> build/lib/semgrep/lsp
copying src/semgrep/lsp/config.py -> build/lib/semgrep/lsp
copying src/semgrep/lsp/types.py -> build/lib/semgrep/lsp
copying src/semgrep/lsp/server.py -> build/lib/semgrep/lsp
copying src/semgrep/lsp/convert.py -> build/lib/semgrep/lsp
creating build/lib/semgrep/formatter
copying src/semgrep/formatter/__init__.py -> build/lib/semgrep/formatter
copying src/semgrep/formatter/text.py -> build/lib/semgrep/formatter
copying src/semgrep/formatter/json.py -> build/lib/semgrep/formatter
copying src/semgrep/formatter/vim.py -> build/lib/semgrep/formatter
copying src/semgrep/formatter/sarif.py -> build/lib/semgrep/formatter
copying src/semgrep/formatter/junit_xml.py -> build/lib/semgrep/formatter
copying src/semgrep/formatter/gitlab_secrets.py -> build/lib/semgrep/formatter
copying src/semgrep/formatter/gitlab_sast.py -> build/lib/semgrep/formatter
copying src/semgrep/formatter/emacs.py -> build/lib/semgrep/formatter
copying src/semgrep/formatter/base.py -> build/lib/semgrep/formatter
creating build/lib/semgrep/external
copying src/semgrep/external/__init__.py -> build/lib/semgrep/external
copying src/semgrep/external/git_url_parser.py -> build/lib/semgrep/external
copying src/semgrep/external/pymmh3.py -> build/lib/semgrep/external
copying src/semgrep/external/junit_xml.py -> build/lib/semgrep/external
creating build/lib/semgrep/commands
copying src/semgrep/commands/__init__.py -> build/lib/semgrep/commands
copying src/semgrep/commands/wrapper.py -> build/lib/semgrep/commands
copying src/semgrep/commands/scan.py -> build/lib/semgrep/commands
copying src/semgrep/commands/ci.py -> build/lib/semgrep/commands
copying src/semgrep/commands/shouldafound.py -> build/lib/semgrep/commands
copying src/semgrep/commands/publish.py -> build/lib/semgrep/commands
copying src/semgrep/commands/lsp.py -> build/lib/semgrep/commands
copying src/semgrep/commands/login.py -> build/lib/semgrep/commands
copying src/semgrep/commands/install.py -> build/lib/semgrep/commands
creating build/lib/semgrep/bin
copying src/semgrep/bin/__init__.py -> build/lib/semgrep/bin
creating build/lib/semgrep/app
copying src/semgrep/app/version.py -> build/lib/semgrep/app
copying src/semgrep/app/registry.py -> build/lib/semgrep/app
copying src/semgrep/app/auth.py -> build/lib/semgrep/app
copying src/semgrep/app/__init__.py -> build/lib/semgrep/app
copying src/semgrep/app/session.py -> build/lib/semgrep/app
copying src/semgrep/app/scans.py -> build/lib/semgrep/app
running egg_info
creating src/semgrep.egg-info
writing src/semgrep.egg-info/PKG-INFO
writing dependency_links to src/semgrep.egg-info/dependency_links.txt
writing entry points to src/semgrep.egg-info/entry_points.txt
writing requirements to src/semgrep.egg-info/requires.txt
writing top-level names to src/semgrep.egg-info/top_level.txt
writing manifest file 'src/semgrep.egg-info/SOURCES.txt'
reading manifest file 'src/semgrep.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file 'src/semgrep.egg-info/SOURCES.txt'
/nix/store/rwg6wl47w36kb6szl8la1cpkmp80g6vj-python3.10-setuptools-63.2.0/lib/python3.10/site-packages/setuptools/command/build_py.py:153: SetuptoolsDeprecationWarning:     Installing 'semgrep.lang' as data is deprecated, please list it in `packages`.
    !!


    ############################
    # Package would be ignored #
    ############################
    Python recognizes 'semgrep.lang' as an importable package,
    but it is not listed in the `packages` configuration of setuptools.

    'semgrep.lang' has been automatically added to the distribution only
    because it may contain data files, but this behavior is likely to change
    in future versions of setuptools (and therefore is considered deprecated).

    Please make sure that 'semgrep.lang' is included as a package by using
    the `packages` configuration field or the proper discovery methods
    (for example by using `find_namespace_packages(...)`/`find_namespace:`
    instead of `find_packages(...)`/`find:`).

    You can read more about "package discovery" and "data files" on setuptools
    documentation page.


!!

  check.warn(importable)
/nix/store/rwg6wl47w36kb6szl8la1cpkmp80g6vj-python3.10-setuptools-63.2.0/lib/python3.10/site-packages/setuptools/command/build_py.py:153: SetuptoolsDeprecationWarning:     Installing 'semgrep.templates' as data is deprecated, please list it in `packages`.
    !!


    ############################
    # Package would be ignored #
    ############################
    Python recognizes 'semgrep.templates' as an importable package,
    but it is not listed in the `packages` configuration of setuptools.

    'semgrep.templates' has been automatically added to the distribution only
    because it may contain data files, but this behavior is likely to change
    in future versions of setuptools (and therefore is considered deprecated).

    Please make sure that 'semgrep.templates' is included as a package by using
    the `packages` configuration field or the proper discovery methods
    (for example by using `find_namespace_packages(...)`/`find_namespace:`
    instead of `find_packages(...)`/`find:`).

    You can read more about "package discovery" and "data files" on setuptools
    documentation page.


!!

  check.warn(importable)
creating build/lib/semgrep/lang
copying src/semgrep/lang/lang.json -> build/lib/semgrep/lang
creating build/lib/semgrep/templates
copying src/semgrep/templates/.semgrepignore -> build/lib/semgrep/templates
copying src/semgrep/bin/semgrep-core -> build/lib/semgrep/bin
copying src/semgrep/semgrep_interfaces/rule_schema.yaml -> build/lib/semgrep/semgrep_interfaces
/nix/store/rwg6wl47w36kb6szl8la1cpkmp80g6vj-python3.10-setuptools-63.2.0/lib/python3.10/site-packages/setuptools/command/install.py:34: SetuptoolsDeprecationWarning: setup.py install is deprecated. Use build and pip and other standards-based tools.
  warnings.warn(
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data
creating build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib
creating build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semdep
copying build/lib/semdep/find_lockfiles.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semdep
copying build/lib/semdep/package_restrictions.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semdep
copying build/lib/semdep/parse_lockfile.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semdep
copying build/lib/semdep/__init__.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semdep
copying build/lib/semdep/models.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semdep
creating build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep
creating build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/templates
copying build/lib/semgrep/templates/.semgrepignore -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/templates
creating build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/lang
copying build/lib/semgrep/lang/lang.json -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/lang
creating build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/app
copying build/lib/semgrep/app/scans.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/app
copying build/lib/semgrep/app/session.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/app
copying build/lib/semgrep/app/__init__.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/app
copying build/lib/semgrep/app/auth.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/app
copying build/lib/semgrep/app/registry.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/app
copying build/lib/semgrep/app/version.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/app
creating build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/bin
copying build/lib/semgrep/bin/semgrep-core -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/bin
copying build/lib/semgrep/bin/__init__.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/bin
creating build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/commands
copying build/lib/semgrep/commands/install.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/commands
copying build/lib/semgrep/commands/login.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/commands
copying build/lib/semgrep/commands/lsp.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/commands
copying build/lib/semgrep/commands/publish.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/commands
copying build/lib/semgrep/commands/shouldafound.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/commands
copying build/lib/semgrep/commands/ci.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/commands
copying build/lib/semgrep/commands/scan.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/commands
copying build/lib/semgrep/commands/wrapper.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/commands
copying build/lib/semgrep/commands/__init__.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/commands
creating build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/external
copying build/lib/semgrep/external/junit_xml.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/external
copying build/lib/semgrep/external/pymmh3.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/external
copying build/lib/semgrep/external/git_url_parser.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/external
copying build/lib/semgrep/external/__init__.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/external
creating build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/formatter
copying build/lib/semgrep/formatter/base.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/formatter
copying build/lib/semgrep/formatter/emacs.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/formatter
copying build/lib/semgrep/formatter/gitlab_sast.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/formatter
copying build/lib/semgrep/formatter/gitlab_secrets.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/formatter
copying build/lib/semgrep/formatter/junit_xml.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/formatter
copying build/lib/semgrep/formatter/sarif.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/formatter
copying build/lib/semgrep/formatter/vim.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/formatter
copying build/lib/semgrep/formatter/json.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/formatter
copying build/lib/semgrep/formatter/text.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/formatter
copying build/lib/semgrep/formatter/__init__.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/formatter
creating build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/lsp
copying build/lib/semgrep/lsp/convert.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/lsp
copying build/lib/semgrep/lsp/server.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/lsp
copying build/lib/semgrep/lsp/types.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/lsp
copying build/lib/semgrep/lsp/config.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/lsp
copying build/lib/semgrep/lsp/metrics.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/lsp
copying build/lib/semgrep/lsp/run_semgrep.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/lsp
copying build/lib/semgrep/lsp/__init__.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/lsp
creating build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/semgrep_interfaces
copying build/lib/semgrep/semgrep_interfaces/rule_schema.yaml -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/semgrep_interfaces
copying build/lib/semgrep/semgrep_interfaces/__init__.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/semgrep_interfaces
copying build/lib/semgrep/semgrep_interfaces/semgrep_output_v0.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep/semgrep_interfaces
copying build/lib/semgrep/__init__.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep
copying build/lib/semgrep/__main__.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep
copying build/lib/semgrep/autofix.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep
copying build/lib/semgrep/cli.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep
copying build/lib/semgrep/constants.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep
copying build/lib/semgrep/core_output.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep
copying build/lib/semgrep/core_runner.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep
copying build/lib/semgrep/dependency_aware_rule.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep
copying build/lib/semgrep/env.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep
copying build/lib/semgrep/error_handler.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep
copying build/lib/semgrep/git.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep
copying build/lib/semgrep/join_rule.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep
copying build/lib/semgrep/meta.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep
copying build/lib/semgrep/metrics.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep
copying build/lib/semgrep/output.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep
copying build/lib/semgrep/parsing_data.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep
copying build/lib/semgrep/rule.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep
copying build/lib/semgrep/rule_match.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep
copying build/lib/semgrep/semgrep_main.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep
copying build/lib/semgrep/state.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep
copying build/lib/semgrep/target_manager.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep
copying build/lib/semgrep/util.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep
copying build/lib/semgrep/bytesize.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep
copying build/lib/semgrep/config_resolver.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep
copying build/lib/semgrep/default_group.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep
copying build/lib/semgrep/dump_ast.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep
copying build/lib/semgrep/error.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep
copying build/lib/semgrep/ignores.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep
copying build/lib/semgrep/job_postings.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep
copying build/lib/semgrep/nosemgrep.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep
copying build/lib/semgrep/notifications.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep
copying build/lib/semgrep/output_from_core.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep
copying build/lib/semgrep/profile_manager.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep
copying build/lib/semgrep/profiling.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep
copying build/lib/semgrep/project.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep
copying build/lib/semgrep/rule_lang.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep
copying build/lib/semgrep/semgrep_core.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep
copying build/lib/semgrep/semgrep_types.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep
copying build/lib/semgrep/settings.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep
copying build/lib/semgrep/terminal.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep
copying build/lib/semgrep/test.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep
copying build/lib/semgrep/types.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep
copying build/lib/semgrep/verbose_logging.py -> build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep
running install_egg_info
Copying src/semgrep.egg-info to build/bdist.linux-x86_64/wheel/semgrep-0.108.0.data/purelib/semgrep-0.108.0-py3.10.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/semgrep-0.108.0.dist-info/WHEEL
creating 'dist/semgrep-0.108.0-cp37.cp38.cp39.py37.py38.py39-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'semgrep-0.108.0.data/purelib/semdep/__init__.py'
adding 'semgrep-0.108.0.data/purelib/semdep/find_lockfiles.py'
adding 'semgrep-0.108.0.data/purelib/semdep/models.py'
adding 'semgrep-0.108.0.data/purelib/semdep/package_restrictions.py'
adding 'semgrep-0.108.0.data/purelib/semdep/parse_lockfile.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/__init__.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/__main__.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/autofix.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/bytesize.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/cli.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/config_resolver.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/constants.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/core_output.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/core_runner.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/default_group.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/dependency_aware_rule.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/dump_ast.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/env.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/error.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/error_handler.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/git.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/ignores.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/job_postings.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/join_rule.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/meta.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/metrics.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/nosemgrep.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/notifications.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/output.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/output_from_core.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/parsing_data.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/profile_manager.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/profiling.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/project.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/rule.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/rule_lang.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/rule_match.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/semgrep_core.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/semgrep_main.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/semgrep_types.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/settings.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/state.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/target_manager.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/terminal.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/test.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/types.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/util.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/verbose_logging.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/app/__init__.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/app/auth.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/app/registry.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/app/scans.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/app/session.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/app/version.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/bin/__init__.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/bin/semgrep-core'
adding 'semgrep-0.108.0.data/purelib/semgrep/commands/__init__.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/commands/ci.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/commands/install.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/commands/login.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/commands/lsp.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/commands/publish.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/commands/scan.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/commands/shouldafound.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/commands/wrapper.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/external/__init__.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/external/git_url_parser.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/external/junit_xml.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/external/pymmh3.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/formatter/__init__.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/formatter/base.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/formatter/emacs.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/formatter/gitlab_sast.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/formatter/gitlab_secrets.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/formatter/json.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/formatter/junit_xml.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/formatter/sarif.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/formatter/text.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/formatter/vim.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/lang/lang.json'
adding 'semgrep-0.108.0.data/purelib/semgrep/lsp/__init__.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/lsp/config.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/lsp/convert.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/lsp/metrics.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/lsp/run_semgrep.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/lsp/server.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/lsp/types.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/semgrep_interfaces/__init__.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/semgrep_interfaces/rule_schema.yaml'
adding 'semgrep-0.108.0.data/purelib/semgrep/semgrep_interfaces/semgrep_output_v0.py'
adding 'semgrep-0.108.0.data/purelib/semgrep/templates/.semgrepignore'
adding 'semgrep-0.108.0.dist-info/METADATA'
adding 'semgrep-0.108.0.dist-info/WHEEL'
adding 'semgrep-0.108.0.dist-info/entry_points.txt'
adding 'semgrep-0.108.0.dist-info/top_level.txt'
adding 'semgrep-0.108.0.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
installing
Executing pipInstallPhase
/build/cli/dist /build/cli
Processing ./semgrep-0.108.0-cp37.cp38.cp39.py37.py38.py39-none-any.whl
Requirement already satisfied: requests~=2.22 in /nix/store/rnax3b14r9ala2f1rfr9cfmw5ds1jvg6-python3.10-requests-2.28.1/lib/python3.10/site-packages (from semgrep==0.108.0) (2.28.1)
Requirement already satisfied: urllib3~=1.26 in /nix/store/8szkdjl3my260fhlgpf3833ivakazylb-python3.10-urllib3-1.26.11/lib/python3.10/site-packages (from semgrep==0.108.0) (1.26.11)
Requirement already satisfied: python-lsp-jsonrpc~=1.0.0 in /nix/store/1bbs0la0badl1dhmbs8wvcbnqkv76z3y-python3.10-python-lsp-jsonrpc-1.0.0/lib/python3.10/site-packages (from semgrep==0.108.0) (1.0.0)
Requirement already satisfied: click-option-group~=0.5 in /nix/store/8ppx9dgp5rr4ipaglj9c94vyfi0f6mz9-python3.10-click-option-group-0.5.3/lib/python3.10/site-packages (from semgrep==0.108.0) (0.5.3)
Requirement already satisfied: packaging~=21.0 in /nix/store/khi1d0hlb14ryimzbl3cx9z8180hn6wb-python3.10-packaging-21.3/lib/python3.10/site-packages (from semgrep==0.108.0) (21.3)
Requirement already satisfied: ruamel.yaml<0.18,>=0.16.0 in /nix/store/7fsz49n1hz0hv2859whpdi5kshkxfb2c-python3.10-ruamel-yaml-0.17.21/lib/python3.10/site-packages (from semgrep==0.108.0) (0.17.21)
Requirement already satisfied: defusedxml~=0.7.1 in /nix/store/6mx81qnqzlc7yslsqnqh7rhg4z769397-python3.10-defusedxml-0.7.1/lib/python3.10/site-packages (from semgrep==0.108.0) (0.7.1)
Requirement already satisfied: wcmatch~=8.3 in /nix/store/rl7lgq81p6bh4v2vflkxi9jal23mg6d4-python3.10-wcmatch-8.4/lib/python3.10/site-packages (from semgrep==0.108.0) (8.4)
Requirement already satisfied: peewee~=3.14 in /nix/store/3xmhshq6mcpnv56n8j85qhg7vx2icqq4-python3.10-peewee-3.15.1/lib/python3.10/site-packages (from semgrep==0.108.0) (3.15.1)
ERROR: Could not find a version that satisfies the requirement attrs~=21.3 (from semgrep) (from versions: none)
ERROR: No matching distribution found for attrs~=21.3

error: builder for '/nix/store/j2xkqpjqqljsgm603xwqiappjhr2g875-semgrep-0.108.0.drv' failed with exit code 1
```
### Expected behavior
It builds.

### Notify maintainers
@06kellyjac @ambroisie

cc @arcz

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
% nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.2, NixOS, 22.11 (Raccoon), 22.11pre402830.5e804cd8a27`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(kevincox): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188310
