From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vyper: init at 0.2.8
Date: Tue, 24 Nov 2020 11:06:54 +0000
Message-ID: <104758.c732833505@nixpkgs.nixlore.dev>
In-Reply-To: <104758@nixpkgs.nixlore.dev>
References: <104758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104758#issuecomment-732833505
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commenting out any one of those ignored tests results in the test failing, for instance if I comment out `"test_calldatacopy"`, the test fails with

```
[gw1] darwin -- Python 3.8.6 /nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/bin/python3.8
file /private/tmp/nix-build-python3.8-vyper-0.2.7.drv-0/vyper-0.2.7/tests/compiler/test_calldatacopy.py, line 1
  def test_calldatacopy(get_contract_from_lll):
E       fixture 'get_contract_from_lll' not found
>       available fixtures: cache, capfd, capfdbinary, caplog, capsys, capsysbinary, cov, doctest_namespace, monkeypatch, no_cover, pytestconfig, record_property, record_testsuite_property, record_xml_attribute, recwarn, testrun_uid, tmp_path, tmp_path_factory, tmpdir, tmpdir_factory, worker_id
>       use 'pytest --fixtures [testpath]' for help on them.

/private/tmp/nix-build-python3.8-vyper-0.2.7.drv-0/vyper-0.2.7/tests/compiler/test_calldatacopy.py:
```

What could be causing this issue?  I'm not very familiar with pytest.
