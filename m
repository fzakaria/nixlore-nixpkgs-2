From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.ruamel-yaml: 0.17.21 -> 0.17.32
Date: Sat, 01 Jul 2023 12:00:08 +0000
Message-ID: <238951.c1615871781@nixpkgs.nixlore.dev>
In-Reply-To: <238951@nixpkgs.nixlore.dev>
References: <238951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238951#issuecomment-1615871781
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did ofborg rebuild the 500+ packages ? It break awscli2 and probably many more.

```
error: builder for '/nix/store/hj1l9k0hp3nk5jb7zscd2cmj3id2z72k-awscli2-2.12.5.drv' failed with exit code 1;
       last 10 log lines:
       > =========================== short test summary info ============================
       > FAILED tests/unit/customizations/cloudformation/test_yamlhelper.py::TestYaml::test_parse_yaml_preserve_elements_order - AssertionError: 'B_Resource:\n  Key2:\n    Name: name2\n  [85 chars]e1\n' !...
       > FAILED tests/unit/customizations/cloudformation/test_yamlhelper.py::TestYaml::test_yaml_merge_tag - AssertionError: False is not true
       > FAILED tests/unit/customizations/eks/test_kubeconfig.py::TestKubeconfigValidator::test_valid - AssertionError: Valid file /build/source/tests/functional/eks/testdata/vali...
       > FAILED tests/unit/customizations/eks/test_update_kubeconfig.py::TestKubeconfigSelector::test_arg_override - awscli.customizations.eks.kubeconfig.KubeconfigCorruptedError: preferences ...
       > FAILED tests/unit/customizations/eks/test_update_kubeconfig.py::TestKubeconfigSelector::test_arg_override_first_corrupted - awscli.customizations.eks.kubeconfig.KubeconfigCorruptedError: preferences ...
       > FAILED tests/unit/customizations/eks/test_update_kubeconfig.py::TestKubeconfigSelector::test_choose_env_only - awscli.customizations.eks.kubeconfig.KubeconfigCorruptedError: preferences ...
       > FAILED tests/unit/customizations/eks/test_update_kubeconfig.py::TestKubeconfigSelector::test_choose_existing - awscli.customizations.eks.kubeconfig.KubeconfigCorruptedError: preferences ...
       > ============ 7 failed, 7064 passed, 3 skipped in 122.82s (0:02:02) =============
       > /nix/store/blpvf60m29q02c0lc5fyhim30ma4y1vv-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/hj1l9k0hp3nk5jb7zscd2cmj3id2z72k-awscli2-2.12.5.drv'.

```
I have tested with a lower version bump (0.17.26) and I needed https://github.com/SuperSandro2000/nixpkgs/pull/23 to build awscli2
