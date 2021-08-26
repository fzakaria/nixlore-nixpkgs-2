From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.poetry: 1.1.7 -> 1.1.8
Date: Thu, 26 Aug 2021 12:00:35 +0000
Message-ID: <135502.c906345127@nixpkgs.nixlore.dev>
In-Reply-To: <135502@nixpkgs.nixlore.dev>
References: <135502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135502#issuecomment-906345127
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pylint fails to build with:

```
_____________________ test_vcg_files[packages_No_Name.vcg] _____________________
[gw5] linux -- Python 3.8.11 /nix/store/csf3w46ch5xcz8rjacd4vmx6cq9bxwcq-python3-3.8.11/bin/python3.8
generated_file = 'packages_No_Name.vcg'
    @pytest.mark.usefixtures("setup_vcg")
    @pytest.mark.parametrize("generated_file", VCG_FILES)
    def test_vcg_files(generated_file):
>       _assert_files_are_equal(generated_file)
tests/pyreverse/test_writer.py:152:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
tests/pyreverse/test_writer.py:169: in _assert_files_are_equal
    generated = _file_lines(generated_file)
tests/pyreverse/test_writer.py:62: in _file_lines
    with codecs.open(path, encoding="latin1") as stream:
...
E       FileNotFoundError: [Errno 2] No such file or directory: 'packages_No_Name.vcg'

/nix/store/csf3w46ch5xcz8rjacd4vmx6cq9bxwcq-python3-3.8.11/lib/python3.8/codecs.py:905: FileNotFoundError
```
