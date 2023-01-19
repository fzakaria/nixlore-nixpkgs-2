From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hatch check phase fail at build time
Date: Thu, 19 Jan 2023 23:35:44 +0000
Message-ID: <209358.c1397745274@nixpkgs.nixlore.dev>
In-Reply-To: <209358@nixpkgs.nixlore.dev>
References: <209358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209358#issuecomment-1397745274
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `sys.executable()` called from the (second of the) `with` statements of https://github.com/pypa/hatch/blob/735eb2a24137e579f9e984bc3c9be6352b73e0df/tests/cli/run/test_run.py#L483-L520 has a different output (name) to that from the call at the end. I was saying, this doesn't matter, as _both_ are coming from the same nixpkgs package. I'm not a maintainer, so I can't say we should disable the test; however the specific failure we see is not an indication of a problem with a nix build.

```python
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


    assert output_file.read_text().strip().lower() == sys.executable.lower()
```

We might want to patch the `config['tool']['hatch']['scripts'] = {'py': 'python -c {args}'}` line to call `python3.10` instead — I'm new to hatch, but that seems to be what we need to change?
