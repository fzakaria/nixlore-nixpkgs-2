From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: wrap setuptools in hook for catching conflicts
Date: Thu, 15 Sep 2022 06:54:36 +0000
Message-ID: <185815.c1247660712@nixpkgs.nixlore.dev>
In-Reply-To: <185815@nixpkgs.nixlore.dev>
References: <185815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185815#issuecomment-1247660712
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting past `python3Packages.pdm-pep517` I now see similar import failures in `mypy` (or is it `pip`?):
```
nix build --no-link -f. -L mypy
python3.10-mypy> Sourcing python-remove-tests-dir-hook
python3.10-mypy> Sourcing python-catch-conflicts-hook.sh
python3.10-mypy> Sourcing python-remove-bin-bytecode-hook.sh
python3.10-mypy> Sourcing pip-build-hook
python3.10-mypy> Using pipBuildPhase
python3.10-mypy> Using pipShellHook
python3.10-mypy> Sourcing pip-install-hook
python3.10-mypy> Using pipInstallPhase
python3.10-mypy> Sourcing python-imports-check-hook.sh
python3.10-mypy> Using pythonImportsCheckPhase
python3.10-mypy> Sourcing python-namespaces-hook
python3.10-mypy> Sourcing python-catch-conflicts-hook.sh
python3.10-mypy> unpacking sources
python3.10-mypy> unpacking source archive /nix/store/mcqjn6vd5qs39ijj2slpikmm5z8b6286-source
python3.10-mypy> source root is source
python3.10-mypy> setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tox.ini
python3.10-mypy> patching sources
python3.10-mypy> configuring
python3.10-mypy> no configure script, doing nothing
python3.10-mypy> building
python3.10-mypy> Executing pipBuildPhase
python3.10-mypy> Creating a wheel...
python3.10-mypy> WARNING: The directory '/homeless-shelter/.cache/pip' or its parent directory is not owned or is not writable by the current user. The cache has been disabled. Check the permissions and owner of that directory. If executing pip with sudo, you should use sudo's -H flag.
python3.10-mypy> Processing /build/source
python3.10-mypy>   Running command Preparing metadata (pyproject.toml)
python3.10-mypy>   Preparing metadata (pyproject.toml) ... done
python3.10-mypy> ERROR: Exception:
python3.10-mypy> Traceback (most recent call last):
python3.10-mypy>   File "/nix/store/xbxx4rybspani1wxp7aph1925z2f8prp-python3.10-pip-22.1.2/lib/python3.10/site-packages/pip/_internal/cli/base_command.py", line 167, in exc_logging_wrapper
python3.10-mypy>     status = run_func(*args)
python3.10-mypy>   File "/nix/store/xbxx4rybspani1wxp7aph1925z2f8prp-python3.10-pip-22.1.2/lib/python3.10/site-packages/pip/_internal/cli/req_command.py", line 205, in wrapper
python3.10-mypy>     return func(self, options, args)
python3.10-mypy>   File "/nix/store/xbxx4rybspani1wxp7aph1925z2f8prp-python3.10-pip-22.1.2/lib/python3.10/site-packages/pip/_internal/commands/wheel.py", line 145, in run
python3.10-mypy>     requirement_set = resolver.resolve(reqs, check_supported_wheels=True)
python3.10-mypy>   File "/nix/store/xbxx4rybspani1wxp7aph1925z2f8prp-python3.10-pip-22.1.2/lib/python3.10/site-packages/pip/_internal/resolution/resolvelib/resolver.py", line 75, in resolve
python3.10-mypy>     collected = self.factory.collect_root_requirements(root_reqs)
python3.10-mypy>   File "/nix/store/xbxx4rybspani1wxp7aph1925z2f8prp-python3.10-pip-22.1.2/lib/python3.10/site-packages/pip/_internal/resolution/resolvelib/factory.py", line 506, in collect_root_requirements
python3.10-mypy>     req = self._make_requirement_from_install_req(
python3.10-mypy>   File "/nix/store/xbxx4rybspani1wxp7aph1925z2f8prp-python3.10-pip-22.1.2/lib/python3.10/site-packages/pip/_internal/resolution/resolvelib/factory.py", line 468, in _make_requirement_from_install_req
python3.10-mypy>     cand = self._make_candidate_from_link(
python3.10-mypy>   File "/nix/store/xbxx4rybspani1wxp7aph1925z2f8prp-python3.10-pip-22.1.2/lib/python3.10/site-packages/pip/_internal/resolution/resolvelib/factory.py", line 215, in _make_candidate_from_link
python3.10-mypy>     self._link_candidate_cache[link] = LinkCandidate(
python3.10-mypy>   File "/nix/store/xbxx4rybspani1wxp7aph1925z2f8prp-python3.10-pip-22.1.2/lib/python3.10/site-packages/pip/_internal/resolution/resolvelib/candidates.py", line 291, in __init__
python3.10-mypy>     super().__init__(
python3.10-mypy>   File "/nix/store/xbxx4rybspani1wxp7aph1925z2f8prp-python3.10-pip-22.1.2/lib/python3.10/site-packages/pip/_internal/resolution/resolvelib/candidates.py", line 161, in __init__
python3.10-mypy>     self.dist = self._prepare()
python3.10-mypy>   File "/nix/store/xbxx4rybspani1wxp7aph1925z2f8prp-python3.10-pip-22.1.2/lib/python3.10/site-packages/pip/_internal/resolution/resolvelib/candidates.py", line 230, in _prepare
python3.10-mypy>     dist = self._prepare_distribution()
python3.10-mypy>   File "/nix/store/xbxx4rybspani1wxp7aph1925z2f8prp-python3.10-pip-22.1.2/lib/python3.10/site-packages/pip/_internal/resolution/resolvelib/candidates.py", line 302, in _prepare_distribution
python3.10-mypy>     return preparer.prepare_linked_requirement(self._ireq, parallel_builds=True)
python3.10-mypy>   File "/nix/store/xbxx4rybspani1wxp7aph1925z2f8prp-python3.10-pip-22.1.2/lib/python3.10/site-packages/pip/_internal/operations/prepare.py", line 428, in prepare_linked_requirement
python3.10-mypy>     return self._prepare_linked_requirement(req, parallel_builds)
python3.10-mypy>   File "/nix/store/xbxx4rybspani1wxp7aph1925z2f8prp-python3.10-pip-22.1.2/lib/python3.10/site-packages/pip/_internal/operations/prepare.py", line 497, in _prepare_linked_requirement
python3.10-mypy>     dist = _get_prepared_distribution(
python3.10-mypy>   File "/nix/store/xbxx4rybspani1wxp7aph1925z2f8prp-python3.10-pip-22.1.2/lib/python3.10/site-packages/pip/_internal/operations/prepare.py", line 58, in _get_prepared_distribution
python3.10-mypy>     abstract_dist.prepare_distribution_metadata(
python3.10-mypy>   File "/nix/store/xbxx4rybspani1wxp7aph1925z2f8prp-python3.10-pip-22.1.2/lib/python3.10/site-packages/pip/_internal/distributions/sdist.py", line 61, in prepare_distribution_metadata
python3.10-mypy>     self.req.prepare_metadata()
python3.10-mypy>   File "/nix/store/xbxx4rybspani1wxp7aph1925z2f8prp-python3.10-pip-22.1.2/lib/python3.10/site-packages/pip/_internal/req/req_install.py", line 526, in prepare_metadata
python3.10-mypy>     self.metadata_directory = generate_metadata(
python3.10-mypy>   File "/nix/store/xbxx4rybspani1wxp7aph1925z2f8prp-python3.10-pip-22.1.2/lib/python3.10/site-packages/pip/_internal/operations/build/metadata.py", line 35, in generate_metadata
python3.10-mypy>     distinfo_dir = backend.prepare_metadata_for_build_wheel(metadata_dir)
python3.10-mypy>   File "/nix/store/xbxx4rybspani1wxp7aph1925z2f8prp-python3.10-pip-22.1.2/lib/python3.10/site-packages/pip/_internal/utils/misc.py", line 706, in prepare_metadata_for_build_wheel
python3.10-mypy>     return super().prepare_metadata_for_build_wheel(
python3.10-mypy>   File "/nix/store/xbxx4rybspani1wxp7aph1925z2f8prp-python3.10-pip-22.1.2/lib/python3.10/site-packages/pip/_vendor/pep517/wrappers.py", line 188, in prepare_metadata_for_build_wheel
python3.10-mypy>     return self._call_hook('prepare_metadata_for_build_wheel', {
python3.10-mypy>   File "/nix/store/xbxx4rybspani1wxp7aph1925z2f8prp-python3.10-pip-22.1.2/lib/python3.10/site-packages/pip/_vendor/pep517/wrappers.py", line 332, in _call_hook
python3.10-mypy>     raise BackendUnavailable(data.get('traceback', ''))
python3.10-mypy> pip._vendor.pep517.wrappers.BackendUnavailable: Traceback (most recent call last):
python3.10-mypy>   File "/nix/store/xbxx4rybspani1wxp7aph1925z2f8prp-python3.10-pip-22.1.2/lib/python3.10/site-packages/pip/_vendor/pep517/in_process/_in_process.py", line 89, in _build_backend
python3.10-mypy>     obj = import_module(mod_path)
python3.10-mypy>   File "/nix/store/7c5cm1a4vndgrygb9yfnwafgad9qaifa-python3-3.10.7/lib/python3.10/importlib/__init__.py", line 126, in import_module
python3.10-mypy>     return _bootstrap._gcd_import(name[level:], package, level)
python3.10-mypy>   File "<frozen importlib._bootstrap>", line 1050, in _gcd_import
python3.10-mypy>   File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
python3.10-mypy>   File "<frozen importlib._bootstrap>", line 992, in _find_and_load_unlocked
python3.10-mypy>   File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
python3.10-mypy>   File "<frozen importlib._bootstrap>", line 1050, in _gcd_import
python3.10-mypy>   File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
python3.10-mypy>   File "<frozen importlib._bootstrap>", line 1004, in _find_and_load_unlocked
python3.10-mypy> ModuleNotFoundError: No module named 'setuptools'
```
