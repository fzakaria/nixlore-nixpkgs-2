From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.home-assistant-chip-{core,clusters}: 2022.12.0 -> 2023.1.0
Date: Sun, 22 Jan 2023 13:55:56 +0000
Message-ID: <211797.c1399494638@nixpkgs.nixlore.dev>
In-Reply-To: <211797@nixpkgs.nixlore.dev>
References: <211797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211797#issuecomment-1399494638
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 211797` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- home-assistant-component-tests.matter
- python-matter-server (python310Packages.python-matter-server)
- python311Packages.home-assistant-chip-core
- python311Packages.python-matter-server

  3 packages built:

- python310Packages.home-assistant-chip-clusters
- python310Packages.home-assistant-chip-core
- python311Packages.home-assistant-chip-clusters
```bash
[...]
error: builder for '/nix/store/c79i07ky26dn5zgrlimqda84bhdgmcxk-python3.11-mobly-1.12.drv' failed with exit code 1;
       last 10 log lines:
       >   /build/source/mobly/utils.py:23: DeprecationWarning: 'pipes' is deprecated and slated for removal in Python 3.13
       >     import pipes
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/mobly/controllers/android_device_lib/callback_handler_test.py::CallbackHandlerTest::test_callback_id_property - AssertionError: "can't set attribute" does not match "property 'callback_id...
       > FAILED tests/mobly/snippet/callback_handler_base_test.py::CallbackHandlerBaseTest::test_callback_id_property - AssertionError: "can't set attribute" does not match "property 'callback_id...
       > FAILED tests/mobly/snippet/callback_handler_base_test.py::CallbackHandlerBaseTest::test_timeout_property - AssertionError: "can't set attribute" does not match "property 'rpc_max_tim...
       > ============= 3 failed, 728 passed, 1 skipped, 1 warning in 2.82s ==============
       > /nix/store/chilfhdcsnmwjl7igrw26j1lrc0zar35-stdenv-linux/setup: line 1570: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/c79i07ky26dn5zgrlimqda84bhdgmcxk-python3.11-mobly-1.12.drv'.
error: 1 dependencies of derivation '/nix/store/qhfk843r89im6wj01sxdz9vnlk9h6fqy-python3.11-home-assistant-chip-core-2023.1.0.drv' failed to build
error: 2 dependencies of derivation '/nix/store/zy6x3xglq5hyc84kb046a0y8bh02scn6-python3-3.11.1-env.drv' failed to build
error: 2 dependencies of derivation '/nix/store/pqfk49yvyxkr61jzyiirp4fclw60wna4-python3.11-python-matter-server-1.0.8.drv' failed to build
error: builder for '/nix/store/n5plw3clh0s6y4vmm14fnl3izd31rd7v-python3.10-python-matter-server-1.0.8.drv' failed with exit code 1;
       last 10 log lines:
       > glibPreInstallPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./python_matter_server-1.0.8-py3-none-any.whl
       > Requirement already satisfied: aiohttp in /nix/store/vdgq39l4f3jgq0bwvxrd3xha0ibpsiqa-python3.10-aiohttp-3.8.1/lib/python3.10/site-packages (from python-matter-server==1.0.8) (3.8.1)
       > Requirement already satisfied: coloredlogs in /nix/store/f2p9s0r3z91qlq5ajvvzs9fj085wjnny-python3.10-coloredlogs-15.0.1/lib/python3.10/site-packages (from python-matter-server==1.0.8) (15.0.1)
       > ERROR: Could not find a version that satisfies the requirement home-assistant-chip-clusters==2022.12.0 (from python-matter-server) (from versions: none)
       > ERROR: No matching distribution found for home-assistant-chip-clusters==2022.12.0
       > 
       For full logs, run 'nix log /nix/store/n5plw3clh0s6y4vmm14fnl3izd31rd7v-python3.10-python-matter-server-1.0.8.drv'.
error: 1 dependencies of derivation '/nix/store/j8vdaz13glm34p7jg8wr0f9iq01qmhn1-homeassistant-test-matter-2023.1.5.drv' failed to build
error: builder for '/nix/store/27lrvg0ngmbf5i3mq6603860yd04syyx-python3.10-python-matter-server-1.0.8.drv' failed with exit code 1;
       last 10 log lines:
       > glibPreInstallPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./python_matter_server-1.0.8-py3-none-any.whl
       > Requirement already satisfied: aiohttp in /nix/store/000b5qfcn34vbq028wxz14nx73aizp8q-python3.10-aiohttp-3.8.3/lib/python3.10/site-packages (from python-matter-server==1.0.8) (3.8.3)
       > Requirement already satisfied: coloredlogs in /nix/store/f2p9s0r3z91qlq5ajvvzs9fj085wjnny-python3.10-coloredlogs-15.0.1/lib/python3.10/site-packages (from python-matter-server==1.0.8) (15.0.1)
       > ERROR: Could not find a version that satisfies the requirement home-assistant-chip-clusters==2022.12.0 (from python-matter-server) (from versions: none)
       > ERROR: No matching distribution found for home-assistant-chip-clusters==2022.12.0
       > 
       For full logs, run 'nix log /nix/store/27lrvg0ngmbf5i3mq6603860yd04syyx-python3.10-python-matter-server-1.0.8.drv'.
```
