From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mocket: Resolve test failures
Date: Fri, 17 Feb 2023 21:45:06 +0000
Message-ID: <216511.c1435310830@nixpkgs.nixlore.dev>
In-Reply-To: <216511@nixpkgs.nixlore.dev>
References: <216511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216511#issuecomment-1435310830
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 216511` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python310Packages.pytest-ansible
- python311Packages.pytest-ansible

  1 package failed to build:

- python311Packages.sopel

  26 packages built:

- ansible (ansible_2_14 ,python310Packages.ansible-core)
- ansible-later (python310Packages.ansible-later)
- ansible-lint (python310Packages.ansible-lint)
- ansible_2_12
- ansible_2_13
- kargo
- parsedmarc (python310Packages.parsedmarc)
- python310Packages.ansible
- python310Packages.ansible-compat
- python310Packages.ansible-kernel
- python310Packages.ansible-runner
- python310Packages.geoip2
- python310Packages.mocket
- python310Packages.sopel
- ttp (python310Packages.ttp)
- python311Packages.ansible
- python311Packages.ansible-compat
- python311Packages.ansible-core
- python311Packages.ansible-kernel
- python311Packages.ansible-later
- python311Packages.ansible-lint
- python311Packages.ansible-runner
- python311Packages.geoip2
- python311Packages.mocket
- python311Packages.parsedmarc
- python311Packages.ttp

sopel issue maybe unrelated:
```
error: builder for '/nix/store/sj9krg0mdd8r98hkiadlrr51n96rhw37-python3.11-sopel-7.1.9.drv' failed with exit code 1;
       last 10 log lines:
       > FAILED test/test_bot.py::test_register_plugin - ValueError: invalid file open mode 'U'
       > FAILED test/test_bot.py::test_register_unregister_plugin - ValueError: invalid file open mode 'U'
       > FAILED test/test_loader.py::test_is_limitable - ValueError: invalid file open mode 'U'
       > FAILED test/test_loader.py::test_is_triggerable - ValueError: invalid file open mode 'U'
       > FAILED test/test_loader.py::test_is_url_callback - ValueError: invalid file open mode 'U'
       > FAILED test/test_loader.py::test_clean_module - ValueError: invalid file open mode 'U'
       > FAILED test/test_loader.py::test_clean_module_idempotency - ValueError: invalid file open mode 'U'
       > FAILED test/test_plugins.py::test_plugin_load_pymod - ValueError: invalid file open mode 'U'
       > ======================== 8 failed, 317 passed in 2.01s =========================
       > /nix/store/b09v23lirgvci3wzszh22mbkdfj0h0yq-stdenv-linux/setup: line 1582: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/sj9krg0mdd8r98hkiadlrr51n96rhw37-python3.11-sopel-7.1.9.drv'.
```
