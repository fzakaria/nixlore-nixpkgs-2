From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.ansible-lint: 5.0.2 -> 5.0.8
Date: Mon, 10 May 2021 13:02:06 +0000
Message-ID: <122442.c836671313@nixpkgs.nixlore.dev>
In-Reply-To: <122442@nixpkgs.nixlore.dev>
References: <122442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122442#issuecomment-836671313
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also `yamllint` should be added to `propagatedBuildInputs`, it is optional, but also part of the test suite.

https://github.com/ansible-community/ansible-lint/blob/58f57e3d549da918842b70326704354f51b50bb3/src/ansiblelint/rules/YamllintRule.py#L16-L25

Also `packaging` dependeny is missing: https://github.com/ansible-community/ansible-lint/blob/v5.0.8/setup.cfg#L75

And even then I get two test failures:

```
______________________________ test_custom_kinds _______________________________
[gw1] linux -- Python 3.8.9 /nix/store/q6gfck5czr67090pwm53xrdyhpg6bx67-python3-3.8.9/bin/python3.8

    def test_custom_kinds():
        """Check if user defined kinds are used."""
        result = run_ansible_lint('-vv', '--offline', 'examples/other/')
        assert result.returncode == 0
        # .yaml-too is not a recognized extension and unless is manually defined
        # in our .ansible-lint config, the test would not identify it as yaml file.
>       assert "Examining examples/other/some.yaml-too of type yaml" in result.stderr
E       AssertionError: assert 'Examining examples/other/some.yaml-too of type yaml' in 'INFO     Added ANSIBLE_LIBRARY=:plugins/modules:./.cache/modules\nINFO     Added ANSIBLE_COLLECTIONS_PATHS=:./.cache/...amllint config.\nINFO     Discovering files to lint: git ls-files -z\nDEBUG    Examining examples/other of type role\n'
E        +  where 'INFO     Added ANSIBLE_LIBRARY=:plugins/modules:./.cache/modules\nINFO     Added ANSIBLE_COLLECTIONS_PATHS=:./.cache/...amllint config.\nINFO     Discovering files to lint: git ls-files -z\nDEBUG    Examining examples/other of type role\n' = CompletedProcess(args=['/nix/store/q6gfck5czr67090pwm53xrdyhpg6bx67-python3-3.8.9/bin/python3.8', '-m', 'ansiblelint',...mllint config.\nINFO     Discovering files to lint: git ls-files -z\nDEBUG    Examining examples/other of type role\n').stderr

result     = CompletedProcess(args=['/nix/store/q6gfck5czr67090pwm53xrdyhpg6bx67-python3-3.8.9/bin/python3.8', '-m', 'ansiblelint',...mllint config.\nINFO     Discovering files to lint: git ls-files -z\nDEBUG    Examining examples/other of type role\n')

test/TestExamples.py:66: AssertionError
_____________________________ test_rule_no_handler _____________________________
[gw10] linux -- Python 3.8.9 /nix/store/q6gfck5czr67090pwm53xrdyhpg6bx67-python3-3.8.9/bin/python3.8

    def test_rule_no_handler() -> None:
        """Verify rule."""
        collection = RulesCollection()
        collection.register(UseHandlerRatherThanWhenChangedRule())

        lintable = Lintable('examples/playbooks/rule-no-handler.yml')
        results = Runner(lintable, rules=collection).run()

>       assert len(results) == 3
E       assert 1 == 3
E         +1
E         -3

collection = internal-error: Unexpected internal error
  This error can be caused by internal bugs but also by custom rules. Instea...ove that task to handlers.
parser-error: AnsibleParserError
  Ansible parser fails, this usually indicate invalid file.
lintable   = examples/playbooks/rule-no-handler.yml (playbook)
results    = [[internal-error] (the role 'a-role' was not found in /build/ansible-lint-5.0.8/examples/playbooks/roles:/build/tmp.xb...blem.

The offending line appears to be:

  roles:
    - {role: a-role}  # 1st from within included role
      ^ here
]
```
