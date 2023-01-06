From: "shikanime" <shikanime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hatch check phase fail at build time
Date: Fri, 06 Jan 2023 18:51:16 +0000
Message-ID: <209358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209358
X-GitHub-Login: shikanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build `hatch`

### Build log
```
_________________________ test_scripts_no_environment __________________________
[gw11] darwin -- Python 3.10.9 /nix/store/fbll01zhyfffmshwrrzphmbscmnimn3f-python3-3.10.9/bin/python3.10
hatch = <tests.conftest.CliRunner object at 0x111fef460>
helpers = <module 'tests.helpers.helpers' from '/private/tmp/nix-build-hatch-1.6.3.drv-0/source/tests/helpers/helpers.py'>
temp_dir = Path('/private/tmp/nix-build-hatch-1.6.3.drv-0/tmpdubjsoo_')
config_file = <hatch.config.user.ConfigFile object at 0x112148df0>

    @pytest.mark.requires_internet
    def test_scripts_no_environment(hatch, helpers, temp_dir, config_file):
        config_file.model.template.plugins['default']['tests'] = False
        config_file.save()
    
        project_name = 'My.App'
    
        with temp_dir.as_cwd():
            result = hatch('new', project_name)
    
        assert result.exit_code == 0, result.output
    
        project_path = temp_dir / 'my-app'
        data_path = temp_dir / 'data'
        data_path.mkdir()
    
        project = Project(project_path)
        config = dict(project.raw_config)
        config['tool']['hatch']['scripts'] = {'py': 'python -c {args}'}
        project.save_config(config)
    
        with project_path.as_cwd(env_vars={ConfigEnvVars.DATA: str(data_path)}):
            result = hatch('run', ':py', "import pathlib,sys;pathlib.Path('test.txt').write_text(sys.executable)")
    
        assert result.exit_code == 0, result.output
        assert result.output == helpers.dedent(
            """
            Checking dependencies
            """
        )
    
        output_file = project_path / 'test.txt'
        assert output_file.is_file()
    
        env_data_path = data_path / 'env' / 'virtual'
        assert not env_data_path.exists()
    
>       assert output_file.read_text().strip().lower() == sys.executable.lower()
E       AssertionError: assert '/nix/store/f....9/bin/python' == '/nix/store/f...in/python3.10'
E         Skipping 58 identical leading characters in diff, use -v to show
E         - /bin/python3.10
E         ?            ----
E         + /bin/python

/private/tmp/nix-build-hatch-1.6.3.drv-0/source/tests/cli/run/test_run.py:518: AssertionError
=========================== short test summary info ============================
FAILED tests/cli/run/test_run.py::test_scripts_no_environment
============ 1 failed, 1516 passed, 49 skipped in 244.97s (0:04:04) ============
```
### Notify maintainers
@onny

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.1.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.12.0`
 - channels(...): `"home-manager-22.05.tar.gz"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/209358
