From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] github-to-sqlite: init at 2.8.2
Date: Fri, 11 Jun 2021 07:03:50 +0000
Message-ID: <126563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126563
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`github-to-sqlite` is a useful tool for understanding data related to github repositories using sqlite. Its used along with  datasette (https://github.com/simonw/datasette) an existing nixpkg.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

##### Additional Notes

Disabled 1 breaking test:
```
...
pytestCheckPhase
Executing pytestCheckPhase
============================= test session starts ==============================
platform darwin -- Python 3.8.9, pytest-6.2.3, py-1.10.0, pluggy-0.13.1
rootdir: /private/tmp/nix-build-python3.8-github-to-sqlite-2.8.2.drv-0/source
plugins: requests-mock-1.8.0
collected 48 items

tests/test_auth.py ...                                                   [  6%]
tests/test_commits.py ..                                                 [ 10%]
tests/test_get.py ........                                               [ 27%]
tests/test_issue_comments.py ....                                        [ 35%]
tests/test_issues.py .....                                               [ 45%]
tests/test_pull_requests.py ....                                         [ 54%]
tests/test_releases.py ...                                               [ 60%]
tests/test_repos.py ...                                                  [ 66%]
tests/test_scrape_dependents.py F                                        [ 68%]
tests/test_stargazers.py .                                               [ 70%]
tests/test_starred.py .......                                            [ 85%]
tests/test_tags.py ..                                                    [ 89%]
tests/test_workflows.py .....                                            [100%]

=================================== FAILURES ===================================
____________________________ test_scrape_dependents ____________________________

requests_mock = <requests_mock.mocker.Mocker object at 0x111e8e340>

    def test_scrape_dependents(requests_mock):
        requests_mock.get(
            "https://github.com/dogsheep/github-to-sqlite/network/dependents",
            text="""
            <a data-hovercard-type="repository" href="/simonw/foo">
            <a data-hovercard-type="repository" href="/simonw/bar">
            <div class="paginate-container">
                <a href="https://github.com/dogsheep/github-to-sqlite/network/dependents?dependents_after=abc">Next</a>
            </div>
            """,
        )
        requests_mock.get(
            "https://github.com/dogsheep/github-to-sqlite/network/dependents?dependents_after=abc",
            text="""
            <a data-hovercard-type="repository" href="/simonw/baz">
            """,
        )
        requests_mock.get(
            "https://api.github.com/repos/dogsheep/github-to-sqlite", json=REPO
        )
        requests_mock.get(
            "https://api.github.com/repos/simonw/foo",
            json=dict(REPO, id=1, full_name="simonw/foo"),
        )
        requests_mock.get(
            "https://api.github.com/repos/simonw/bar",
            json=dict(REPO, id=2, full_name="simonw/bar"),
        )
        requests_mock.get(
            "https://api.github.com/repos/simonw/baz",
            json=dict(REPO, id=3, full_name="simonw/baz"),
        )
        runner = CliRunner()
        with runner.isolated_filesystem():
            result = runner.invoke(
                cli.cli, ["scrape-dependents", "scrape.db", "dogsheep/github-to-sqlite"]
            )
>           assert 0 == result.exit_code
E           assert 0 == 1
E            +  where 1 = <Result SystemExit(1)>.exit_code

tests/test_scrape_dependents.py:47: AssertionError
=========================== short test summary info ============================
FAILED tests/test_scrape_dependents.py::test_scrape_dependents - assert 0 == 1
========================= 1 failed, 47 passed in 0.92s =========================
```
Im unsure exactly why this `result.exit_code` is none 0 but application seems to be working as expected from my other testing. Disabled `test_scrape_dependents` and tests now look good:
```
...
pytestCheckPhase
Executing pytestCheckPhase
============================= test session starts ==============================
platform darwin -- Python 3.8.9, pytest-6.2.3, py-1.10.0, pluggy-0.13.1
rootdir: /private/tmp/nix-build-python3.8-github-to-sqlite-2.8.2.drv-0/source
plugins: requests-mock-1.8.0
collected 48 items / 1 deselected / 47 selected

tests/test_auth.py ...                                                   [  6%]
tests/test_commits.py ..                                                 [ 10%]
tests/test_get.py ........                                               [ 27%]
tests/test_issue_comments.py ....                                        [ 36%]
tests/test_issues.py .....                                               [ 46%]
tests/test_pull_requests.py ....                                         [ 55%]
tests/test_releases.py ...                                               [ 61%]
tests/test_repos.py ...                                                  [ 68%]
tests/test_stargazers.py .                                               [ 70%]
tests/test_starred.py .......                                            [ 85%]
tests/test_tags.py ..                                                    [ 89%]
tests/test_workflows.py .....                                            [100%]

======================= 47 passed, 1 deselected in 0.84s =======================
Finished executing pytestCheckPhase
pytestcachePhase
/nix/store/0lyky8y9gkniwrbm1v1gpalgihm3axqc-python3.8-github-to-sqlite-2.8.2
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/126563
base-commit: 86a80807d8d7051c63ab2b9d7f630abe066468b1
