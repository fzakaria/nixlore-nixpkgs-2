From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mkdocs: move to python3Packages.mkdocs and 1.2.1 -> 1.2.3
Date: Mon, 24 Jan 2022 13:36:12 +0000
Message-ID: <156347.rc790747786@nixpkgs.nixlore.dev>
In-Reply-To: <156347.patch.ba480d77224a@nixpkgs.nixlore.dev>
References: <156347@nixpkgs.nixlore.dev> <156347.patch.ba480d77224a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156347#discussion_r790747786
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs/default.nix b/pkgs/development/python-modules/mkdocs/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  pytestFlagsArray = [ "mkdocs/tests/*.py" ];
> +
> +  disabledTests = [
> +    # Don't start a test server
> +    "testing_server"

```
_______________________ ERROR at setup of testing_server _______________________
file /build/source/mkdocs/tests/livereload_tests.py, line 31
  @contextlib.contextmanager
  def testing_server(root, builder=lambda: None, mount_path="/"):
E       fixture 'root' not found
>       available fixtures: cache, capfd, capfdbinary, caplog, capsys, capsysbinary, doctest_namespace, monkeypatch, pytestconfig, record_property, record_testsuite_property, record_xml_attribute, recwarn, tmp_path, tmp_path_factory, tmpdir, tmpdir_factory
>       use 'pytest --fixtures [testpath]' for help on them.
```

Please check where the fixture is supposed to come from.
