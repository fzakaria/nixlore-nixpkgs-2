From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.numdifftools: init at 0.9.39
Date: Wed, 25 Nov 2020 11:36:45 +0000
Message-ID: <102151.c733653840@nixpkgs.nixlore.dev>
In-Reply-To: <102151@nixpkgs.nixlore.dev>
References: <102151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102151#issuecomment-733653840
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build on darwin and I have no idea why:
```
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing setuptools-check-hook
Using setuptoolsCheckPhase
Sourcing pytest-check-hook
Using pytestCheckPhase
Removing setuptoolsCheckPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/fkh564wx1hhr57f0764k6jhn7s19h8zs-numdifftools-0.9.39.tar.gz
source root is numdifftools-0.9.39
setting SOURCE_DATE_EPOCH to timestamp 1560174024 of file numdifftools-0.9.39/setup.cfg
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Executing setuptoolsBuildPhase
Version: 0.9.39
running bdist_wheel
running build
running build_py
creating build
creating build/lib
creating build/lib/numdifftools
copying src/numdifftools/run_benchmark.py -> build/lib/numdifftools
copying src/numdifftools/nd_algopy.py -> build/lib/numdifftools
copying src/numdifftools/limits.py -> build/lib/numdifftools
copying src/numdifftools/fornberg.py -> build/lib/numdifftools
copying src/numdifftools/_find_default_scale.py -> build/lib/numdifftools
copying src/numdifftools/__init__.py -> build/lib/numdifftools
copying src/numdifftools/core.py -> build/lib/numdifftools
copying src/numdifftools/profile_numdifftools.py -> build/lib/numdifftools
copying src/numdifftools/step_generators.py -> build/lib/numdifftools
copying src/numdifftools/nd_statsmodels.py -> build/lib/numdifftools
copying src/numdifftools/testing.py -> build/lib/numdifftools
copying src/numdifftools/example_functions.py -> build/lib/numdifftools
copying src/numdifftools/info.py -> build/lib/numdifftools
copying src/numdifftools/multicomplex.py -> build/lib/numdifftools
copying src/numdifftools/nd_scipy.py -> build/lib/numdifftools
copying src/numdifftools/extrapolation.py -> build/lib/numdifftools
copying src/numdifftools/profiletools.py -> build/lib/numdifftools
copying src/numdifftools/finite_difference.py -> build/lib/numdifftools
creating build/lib/numdifftools/tests
copying src/numdifftools/tests/test_step_generators.py -> build/lib/numdifftools/tests
copying src/numdifftools/tests/test_fornberg.py -> build/lib/numdifftools/tests
copying src/numdifftools/tests/conftest.py -> build/lib/numdifftools/tests
copying src/numdifftools/tests/test_wprofiletools.py -> build/lib/numdifftools/tests
copying src/numdifftools/tests/test_multicomplex.py -> build/lib/numdifftools/tests
copying src/numdifftools/tests/test_example_functions.py -> build/lib/numdifftools/tests
copying src/numdifftools/tests/__init__.py -> build/lib/numdifftools/tests
copying src/numdifftools/tests/test_numdifftools.py -> build/lib/numdifftools/tests
copying src/numdifftools/tests/test_nd_algopy.py -> build/lib/numdifftools/tests
copying src/numdifftools/tests/test_limits.py -> build/lib/numdifftools/tests
copying src/numdifftools/tests/test_extrapolation.py -> build/lib/numdifftools/tests
copying src/numdifftools/tests/hamiltonian.py -> build/lib/numdifftools/tests
copying src/numdifftools/tests/test_scripts.py -> build/lib/numdifftools/tests
running egg_info
writing src/numdifftools.egg-info/PKG-INFO
writing dependency_links to src/numdifftools.egg-info/dependency_links.txt
writing requirements to src/numdifftools.egg-info/requires.txt
writing top-level names to src/numdifftools.egg-info/top_level.txt
reading manifest file 'src/numdifftools.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no files found matching 'THANKS.txt'
warning: no previously-included files found matching 'build_package.py'
warning: no previously-included files matching '*.py[cod]' found anywhere in distribution
warning: no previously-included files matching '*.so' found anywhere in distribution
warning: no previously-included files matching '.svn*' found anywhere in distribution
writing manifest file 'src/numdifftools.egg-info/SOURCES.txt'
copying src/numdifftools/2.session -> build/lib/numdifftools
copying src/numdifftools/__init__.py.bak -> build/lib/numdifftools
copying src/numdifftools/__init__.py_new -> build/lib/numdifftools
copying src/numdifftools/core.py.profile -> build/lib/numdifftools
copying src/numdifftools/hessian_errors.png -> build/lib/numdifftools
copying src/numdifftools/hessian_errors0.png -> build/lib/numdifftools
copying src/numdifftools/hessian_run_times.png -> build/lib/numdifftools
copying src/numdifftools/hessian_run_times0.png -> build/lib/numdifftools
copying src/numdifftools/info.py.bak -> build/lib/numdifftools
copying src/numdifftools/jacobian_errors.png -> build/lib/numdifftools
copying src/numdifftools/jacobian_errors0.png -> build/lib/numdifftools
copying src/numdifftools/jacobian_run_times.png -> build/lib/numdifftools
copying src/numdifftools/jacobian_run_times0.png -> build/lib/numdifftools
copying src/numdifftools/numdifftools.prj -> build/lib/numdifftools
copying src/numdifftools/profile_numdifftools.py.profile -> build/lib/numdifftools
copying src/numdifftools/testing.py.lprof -> build/lib/numdifftools
creating build/lib/numdifftools/.hypothesis
creating build/lib/numdifftools/.hypothesis/examples
creating build/lib/numdifftools/.hypothesis/examples/098858f706727653
copying src/numdifftools/.hypothesis/examples/098858f706727653/2e79183a247776d3 -> build/lib/numdifftools/.hypothesis/examples/098858f706727653
copying src/numdifftools/.hypothesis/examples/098858f706727653/35d4bfdad8bf242c -> build/lib/numdifftools/.hypothesis/examples/098858f706727653
copying src/numdifftools/.hypothesis/examples/098858f706727653/36651b29b26eac06 -> build/lib/numdifftools/.hypothesis/examples/098858f706727653
copying src/numdifftools/.hypothesis/examples/098858f706727653/67cca86b5ac9c5da -> build/lib/numdifftools/.hypothesis/examples/098858f706727653
copying src/numdifftools/.hypothesis/examples/098858f706727653/77ce0377defbd11b -> build/lib/numdifftools/.hypothesis/examples/098858f706727653
copying src/numdifftools/.hypothesis/examples/098858f706727653/81526fe8c00ba2ed -> build/lib/numdifftools/.hypothesis/examples/098858f706727653
copying src/numdifftools/.hypothesis/examples/098858f706727653/957276fd2caff088 -> build/lib/numdifftools/.hypothesis/examples/098858f706727653
creating build/lib/numdifftools/.hypothesis/examples/1dc865f0fd50b5fa
copying src/numdifftools/.hypothesis/examples/1dc865f0fd50b5fa/8247342e137dbb80 -> build/lib/numdifftools/.hypothesis/examples/1dc865f0fd50b5fa
copying src/numdifftools/.hypothesis/examples/1dc865f0fd50b5fa/9694c4ebd673a5e2 -> build/lib/numdifftools/.hypothesis/examples/1dc865f0fd50b5fa
copying src/numdifftools/.hypothesis/examples/1dc865f0fd50b5fa/d7945205d8932894 -> build/lib/numdifftools/.hypothesis/examples/1dc865f0fd50b5fa
creating build/lib/numdifftools/.hypothesis/examples/28d5957029563d22
copying src/numdifftools/.hypothesis/examples/28d5957029563d22/1276c6819565dfb6 -> build/lib/numdifftools/.hypothesis/examples/28d5957029563d22
copying src/numdifftools/.hypothesis/examples/28d5957029563d22/21ec73031e00aac0 -> build/lib/numdifftools/.hypothesis/examples/28d5957029563d22
copying src/numdifftools/.hypothesis/examples/28d5957029563d22/259137cb06d9bc03 -> build/lib/numdifftools/.hypothesis/examples/28d5957029563d22
copying src/numdifftools/.hypothesis/examples/28d5957029563d22/2d558a5667650519 -> build/lib/numdifftools/.hypothesis/examples/28d5957029563d22
copying src/numdifftools/.hypothesis/examples/28d5957029563d22/a4fa647defa221e1 -> build/lib/numdifftools/.hypothesis/examples/28d5957029563d22
copying src/numdifftools/.hypothesis/examples/28d5957029563d22/d3399b7262fb56cb -> build/lib/numdifftools/.hypothesis/examples/28d5957029563d22
creating build/lib/numdifftools/.hypothesis/examples/760724f18e8a290d
copying src/numdifftools/.hypothesis/examples/760724f18e8a290d/2e79183a247776d3 -> build/lib/numdifftools/.hypothesis/examples/760724f18e8a290d
copying src/numdifftools/.hypothesis/examples/760724f18e8a290d/77ce0377defbd11b -> build/lib/numdifftools/.hypothesis/examples/760724f18e8a290d
creating build/lib/numdifftools/.hypothesis/examples/7d0e27808cec7eef
copying src/numdifftools/.hypothesis/examples/7d0e27808cec7eef/05fe405753166f12 -> build/lib/numdifftools/.hypothesis/examples/7d0e27808cec7eef
copying src/numdifftools/.hypothesis/examples/7d0e27808cec7eef/6f5ad581d9e1ac8e -> build/lib/numdifftools/.hypothesis/examples/7d0e27808cec7eef
creating build/lib/numdifftools/.hypothesis/examples/812b033645bdb8f0
copying src/numdifftools/.hypothesis/examples/812b033645bdb8f0/2e79183a247776d3 -> build/lib/numdifftools/.hypothesis/examples/812b033645bdb8f0
copying src/numdifftools/.hypothesis/examples/812b033645bdb8f0/77ce0377defbd11b -> build/lib/numdifftools/.hypothesis/examples/812b033645bdb8f0
creating build/lib/numdifftools/.hypothesis/examples/912c8d8a0c7bd924
copying src/numdifftools/.hypothesis/examples/912c8d8a0c7bd924/9694c4ebd673a5e2 -> build/lib/numdifftools/.hypothesis/examples/912c8d8a0c7bd924
creating build/lib/numdifftools/.hypothesis/examples/bb996a78fe73b0bf
copying src/numdifftools/.hypothesis/examples/bb996a78fe73b0bf/217b16b5ab8cc168 -> build/lib/numdifftools/.hypothesis/examples/bb996a78fe73b0bf
copying src/numdifftools/.hypothesis/examples/bb996a78fe73b0bf/850d364ea5813deb -> build/lib/numdifftools/.hypothesis/examples/bb996a78fe73b0bf
copying src/numdifftools/.hypothesis/examples/bb996a78fe73b0bf/9694c4ebd673a5e2 -> build/lib/numdifftools/.hypothesis/examples/bb996a78fe73b0bf
creating build/lib/numdifftools/.hypothesis/examples/be979d1cb823c3d6
copying src/numdifftools/.hypothesis/examples/be979d1cb823c3d6/05fe405753166f12 -> build/lib/numdifftools/.hypothesis/examples/be979d1cb823c3d6
copying src/numdifftools/.hypothesis/examples/be979d1cb823c3d6/a0687edc1f00aae4 -> build/lib/numdifftools/.hypothesis/examples/be979d1cb823c3d6
copying src/numdifftools/tests/hessian_errors.png -> build/lib/numdifftools/tests
copying src/numdifftools/tests/hessian_run_times.png -> build/lib/numdifftools/tests
copying src/numdifftools/tests/jacobian_errors.png -> build/lib/numdifftools/tests
copying src/numdifftools/tests/jacobian_run_times.png -> build/lib/numdifftools/tests
copying src/numdifftools/tests/travis_install.sh -> build/lib/numdifftools/tests
creating build/lib/numdifftools/tests/.hypothesis
creating build/lib/numdifftools/tests/.hypothesis/examples
creating build/lib/numdifftools/tests/.hypothesis/examples/098858f706727653
copying src/numdifftools/tests/.hypothesis/examples/098858f706727653/12be06ecb0ffddd7 -> build/lib/numdifftools/tests/.hypothesis/examples/098858f706727653
copying src/numdifftools/tests/.hypothesis/examples/098858f706727653/2e79183a247776d3 -> build/lib/numdifftools/tests/.hypothesis/examples/098858f706727653
copying src/numdifftools/tests/.hypothesis/examples/098858f706727653/3255a3ef35a440d5 -> build/lib/numdifftools/tests/.hypothesis/examples/098858f706727653
copying src/numdifftools/tests/.hypothesis/examples/098858f706727653/35d4bfdad8bf242c -> build/lib/numdifftools/tests/.hypothesis/examples/098858f706727653
copying src/numdifftools/tests/.hypothesis/examples/098858f706727653/36651b29b26eac06 -> build/lib/numdifftools/tests/.hypothesis/examples/098858f706727653
copying src/numdifftools/tests/.hypothesis/examples/098858f706727653/67cca86b5ac9c5da -> build/lib/numdifftools/tests/.hypothesis/examples/098858f706727653
copying src/numdifftools/tests/.hypothesis/examples/098858f706727653/77ce0377defbd11b -> build/lib/numdifftools/tests/.hypothesis/examples/098858f706727653
copying src/numdifftools/tests/.hypothesis/examples/098858f706727653/a5e1ef4c8035ef42 -> build/lib/numdifftools/tests/.hypothesis/examples/098858f706727653
copying src/numdifftools/tests/.hypothesis/examples/098858f706727653/fa99eceb6f18a9f1 -> build/lib/numdifftools/tests/.hypothesis/examples/098858f706727653
creating build/lib/numdifftools/tests/.hypothesis/examples/1dc865f0fd50b5fa
copying src/numdifftools/tests/.hypothesis/examples/1dc865f0fd50b5fa/47a2ceeba0a4f705 -> build/lib/numdifftools/tests/.hypothesis/examples/1dc865f0fd50b5fa
copying src/numdifftools/tests/.hypothesis/examples/1dc865f0fd50b5fa/9694c4ebd673a5e2 -> build/lib/numdifftools/tests/.hypothesis/examples/1dc865f0fd50b5fa
copying src/numdifftools/tests/.hypothesis/examples/1dc865f0fd50b5fa/dfd52267c7664222 -> build/lib/numdifftools/tests/.hypothesis/examples/1dc865f0fd50b5fa
creating build/lib/numdifftools/tests/.hypothesis/examples/28d5957029563d22
copying src/numdifftools/tests/.hypothesis/examples/28d5957029563d22/1b5a1e2abd214df3 -> build/lib/numdifftools/tests/.hypothesis/examples/28d5957029563d22
copying src/numdifftools/tests/.hypothesis/examples/28d5957029563d22/259137cb06d9bc03 -> build/lib/numdifftools/tests/.hypothesis/examples/28d5957029563d22
copying src/numdifftools/tests/.hypothesis/examples/28d5957029563d22/4ce5dcf5ebd60a8a -> build/lib/numdifftools/tests/.hypothesis/examples/28d5957029563d22
copying src/numdifftools/tests/.hypothesis/examples/28d5957029563d22/59ac11fd69182d95 -> build/lib/numdifftools/tests/.hypothesis/examples/28d5957029563d22
copying src/numdifftools/tests/.hypothesis/examples/28d5957029563d22/65b8a3a449a3badd -> build/lib/numdifftools/tests/.hypothesis/examples/28d5957029563d22
copying src/numdifftools/tests/.hypothesis/examples/28d5957029563d22/862e06cec3606f35 -> build/lib/numdifftools/tests/.hypothesis/examples/28d5957029563d22
copying src/numdifftools/tests/.hypothesis/examples/28d5957029563d22/a4fa647defa221e1 -> build/lib/numdifftools/tests/.hypothesis/examples/28d5957029563d22
copying src/numdifftools/tests/.hypothesis/examples/28d5957029563d22/d3399b7262fb56cb -> build/lib/numdifftools/tests/.hypothesis/examples/28d5957029563d22
copying src/numdifftools/tests/.hypothesis/examples/28d5957029563d22/e280ba6e173ce9fc -> build/lib/numdifftools/tests/.hypothesis/examples/28d5957029563d22
creating build/lib/numdifftools/tests/.hypothesis/examples/3771655f556da231
copying src/numdifftools/tests/.hypothesis/examples/3771655f556da231/05fe405753166f12 -> build/lib/numdifftools/tests/.hypothesis/examples/3771655f556da231
copying src/numdifftools/tests/.hypothesis/examples/3771655f556da231/e648bbc8ed2a3bb2 -> build/lib/numdifftools/tests/.hypothesis/examples/3771655f556da231
creating build/lib/numdifftools/tests/.hypothesis/examples/760724f18e8a290d
copying src/numdifftools/tests/.hypothesis/examples/760724f18e8a290d/2e79183a247776d3 -> build/lib/numdifftools/tests/.hypothesis/examples/760724f18e8a290d
copying src/numdifftools/tests/.hypothesis/examples/760724f18e8a290d/77ce0377defbd11b -> build/lib/numdifftools/tests/.hypothesis/examples/760724f18e8a290d
creating build/lib/numdifftools/tests/.hypothesis/examples/76834f2c600f7c98
copying src/numdifftools/tests/.hypothesis/examples/76834f2c600f7c98/05fe405753166f12 -> build/lib/numdifftools/tests/.hypothesis/examples/76834f2c600f7c98
copying src/numdifftools/tests/.hypothesis/examples/76834f2c600f7c98/9c7be657061ccb36 -> build/lib/numdifftools/tests/.hypothesis/examples/76834f2c600f7c98
creating build/lib/numdifftools/tests/.hypothesis/examples/7d0e27808cec7eef
copying src/numdifftools/tests/.hypothesis/examples/7d0e27808cec7eef/05fe405753166f12 -> build/lib/numdifftools/tests/.hypothesis/examples/7d0e27808cec7eef
copying src/numdifftools/tests/.hypothesis/examples/7d0e27808cec7eef/6f5ad581d9e1ac8e -> build/lib/numdifftools/tests/.hypothesis/examples/7d0e27808cec7eef
creating build/lib/numdifftools/tests/.hypothesis/examples/812b033645bdb8f0
copying src/numdifftools/tests/.hypothesis/examples/812b033645bdb8f0/77ce0377defbd11b -> build/lib/numdifftools/tests/.hypothesis/examples/812b033645bdb8f0
creating build/lib/numdifftools/tests/.hypothesis/examples/8afdf883123ee76b
copying src/numdifftools/tests/.hypothesis/examples/8afdf883123ee76b/05fe405753166f12 -> build/lib/numdifftools/tests/.hypothesis/examples/8afdf883123ee76b
copying src/numdifftools/tests/.hypothesis/examples/8afdf883123ee76b/6cfdb69d15833f92 -> build/lib/numdifftools/tests/.hypothesis/examples/8afdf883123ee76b
creating build/lib/numdifftools/tests/.hypothesis/examples/912c8d8a0c7bd924
copying src/numdifftools/tests/.hypothesis/examples/912c8d8a0c7bd924/9694c4ebd673a5e2 -> build/lib/numdifftools/tests/.hypothesis/examples/912c8d8a0c7bd924
creating build/lib/numdifftools/tests/.hypothesis/examples/96ef27f8754e9ff9
copying src/numdifftools/tests/.hypothesis/examples/96ef27f8754e9ff9/90de923a32f3f1f4 -> build/lib/numdifftools/tests/.hypothesis/examples/96ef27f8754e9ff9
creating build/lib/numdifftools/tests/.hypothesis/examples/9df7db3459a7ed10
copying src/numdifftools/tests/.hypothesis/examples/9df7db3459a7ed10/70f50246b94ee7f9 -> build/lib/numdifftools/tests/.hypothesis/examples/9df7db3459a7ed10
copying src/numdifftools/tests/.hypothesis/examples/9df7db3459a7ed10/954c15e883872288 -> build/lib/numdifftools/tests/.hypothesis/examples/9df7db3459a7ed10
copying src/numdifftools/tests/.hypothesis/examples/9df7db3459a7ed10/9694c4ebd673a5e2 -> build/lib/numdifftools/tests/.hypothesis/examples/9df7db3459a7ed10
creating build/lib/numdifftools/tests/.hypothesis/examples/a19bdbfc28ea66d9
copying src/numdifftools/tests/.hypothesis/examples/a19bdbfc28ea66d9/9694c4ebd673a5e2 -> build/lib/numdifftools/tests/.hypothesis/examples/a19bdbfc28ea66d9
creating build/lib/numdifftools/tests/.hypothesis/examples/ab39b929c66f1b59
copying src/numdifftools/tests/.hypothesis/examples/ab39b929c66f1b59/80277b03576251bd -> build/lib/numdifftools/tests/.hypothesis/examples/ab39b929c66f1b59
copying src/numdifftools/tests/.hypothesis/examples/ab39b929c66f1b59/9694c4ebd673a5e2 -> build/lib/numdifftools/tests/.hypothesis/examples/ab39b929c66f1b59
copying src/numdifftools/tests/.hypothesis/examples/ab39b929c66f1b59/c897a9ed7254ea86 -> build/lib/numdifftools/tests/.hypothesis/examples/ab39b929c66f1b59
creating build/lib/numdifftools/tests/.hypothesis/examples/b12e13006eb3110f
copying src/numdifftools/tests/.hypothesis/examples/b12e13006eb3110f/05fe405753166f12 -> build/lib/numdifftools/tests/.hypothesis/examples/b12e13006eb3110f
copying src/numdifftools/tests/.hypothesis/examples/b12e13006eb3110f/9c7be657061ccb36 -> build/lib/numdifftools/tests/.hypothesis/examples/b12e13006eb3110f
creating build/lib/numdifftools/tests/.hypothesis/examples/b9d7c612ef592b6d
copying src/numdifftools/tests/.hypothesis/examples/b9d7c612ef592b6d/05fe405753166f12 -> build/lib/numdifftools/tests/.hypothesis/examples/b9d7c612ef592b6d
copying src/numdifftools/tests/.hypothesis/examples/b9d7c612ef592b6d/6f5ad581d9e1ac8e -> build/lib/numdifftools/tests/.hypothesis/examples/b9d7c612ef592b6d
creating build/lib/numdifftools/tests/.hypothesis/examples/bb996a78fe73b0bf
copying src/numdifftools/tests/.hypothesis/examples/bb996a78fe73b0bf/217b16b5ab8cc168 -> build/lib/numdifftools/tests/.hypothesis/examples/bb996a78fe73b0bf
copying src/numdifftools/tests/.hypothesis/examples/bb996a78fe73b0bf/4fd6faac3bc04d80 -> build/lib/numdifftools/tests/.hypothesis/examples/bb996a78fe73b0bf
copying src/numdifftools/tests/.hypothesis/examples/bb996a78fe73b0bf/9694c4ebd673a5e2 -> build/lib/numdifftools/tests/.hypothesis/examples/bb996a78fe73b0bf
creating build/lib/numdifftools/tests/.hypothesis/examples/be979d1cb823c3d6
copying src/numdifftools/tests/.hypothesis/examples/be979d1cb823c3d6/05fe405753166f12 -> build/lib/numdifftools/tests/.hypothesis/examples/be979d1cb823c3d6
copying src/numdifftools/tests/.hypothesis/examples/be979d1cb823c3d6/e85d39e736a6dcf3 -> build/lib/numdifftools/tests/.hypothesis/examples/be979d1cb823c3d6
creating build/lib/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658
copying src/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/0fd1a64a73302e6c -> build/lib/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658
copying src/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/10aefc2c77cfa17e -> build/lib/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658
copying src/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/12fd6d9b8dc25542 -> build/lib/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658
copying src/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/1fd05e3787b8bf92 -> build/lib/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658
copying src/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/2cd0a43d32e455a6 -> build/lib/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658
copying src/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/3a6edce824e507a0 -> build/lib/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658
copying src/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/461d8d5cc556f722 -> build/lib/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658
copying src/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/47d503eaf780da42 -> build/lib/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658
copying src/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/6809c0e16528e8cb -> build/lib/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658
copying src/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/7781e043b9a859ac -> build/lib/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658
copying src/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/80358849f3088a54 -> build/lib/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658
copying src/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/a2acef61484d7517 -> build/lib/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658
copying src/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/b04415ed7259be76 -> build/lib/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658
copying src/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/c00c683bb810716d -> build/lib/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658
copying src/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/d197269e0d6ab73a -> build/lib/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658
copying src/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/d2dd13ebf11dae9b -> build/lib/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658
copying src/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/d46aa63afe90bca0 -> build/lib/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658
copying src/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/d9338dcf9b6e5767 -> build/lib/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658
copying src/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/f0c7a88ba4abc042 -> build/lib/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658
copying src/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/fccb843626863e7e -> build/lib/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658
installing to build/bdist.macosx-10.6-x86_64/wheel
running install
running install_lib
creating build/bdist.macosx-10.6-x86_64
creating build/bdist.macosx-10.6-x86_64/wheel
creating build/bdist.macosx-10.6-x86_64/wheel/numdifftools
copying build/lib/numdifftools/run_benchmark.py -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools
copying build/lib/numdifftools/hessian_errors0.png -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools
copying build/lib/numdifftools/jacobian_run_times0.png -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools
copying build/lib/numdifftools/jacobian_errors.png -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools
copying build/lib/numdifftools/nd_algopy.py -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools
copying build/lib/numdifftools/limits.py -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools
copying build/lib/numdifftools/core.py.profile -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools
copying build/lib/numdifftools/hessian_errors.png -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools
copying build/lib/numdifftools/fornberg.py -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools
creating build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests
copying build/lib/numdifftools/tests/test_step_generators.py -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests
copying build/lib/numdifftools/tests/test_fornberg.py -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests
copying build/lib/numdifftools/tests/conftest.py -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests
copying build/lib/numdifftools/tests/test_wprofiletools.py -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests
copying build/lib/numdifftools/tests/jacobian_errors.png -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests
copying build/lib/numdifftools/tests/test_multicomplex.py -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests
copying build/lib/numdifftools/tests/hessian_errors.png -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests
copying build/lib/numdifftools/tests/test_example_functions.py -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests
copying build/lib/numdifftools/tests/__init__.py -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests
copying build/lib/numdifftools/tests/test_numdifftools.py -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests
creating build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis
creating build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples
creating build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/76834f2c600f7c98
copying build/lib/numdifftools/tests/.hypothesis/examples/76834f2c600f7c98/9c7be657061ccb36 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/76834f2c600f7c98
copying build/lib/numdifftools/tests/.hypothesis/examples/76834f2c600f7c98/05fe405753166f12 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/76834f2c600f7c98
creating build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/812b033645bdb8f0
copying build/lib/numdifftools/tests/.hypothesis/examples/812b033645bdb8f0/77ce0377defbd11b -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/812b033645bdb8f0
creating build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/8afdf883123ee76b
copying build/lib/numdifftools/tests/.hypothesis/examples/8afdf883123ee76b/6cfdb69d15833f92 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/8afdf883123ee76b
copying build/lib/numdifftools/tests/.hypothesis/examples/8afdf883123ee76b/05fe405753166f12 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/8afdf883123ee76b
creating build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/b12e13006eb3110f
copying build/lib/numdifftools/tests/.hypothesis/examples/b12e13006eb3110f/9c7be657061ccb36 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/b12e13006eb3110f
copying build/lib/numdifftools/tests/.hypothesis/examples/b12e13006eb3110f/05fe405753166f12 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/b12e13006eb3110f
creating build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/1dc865f0fd50b5fa
copying build/lib/numdifftools/tests/.hypothesis/examples/1dc865f0fd50b5fa/9694c4ebd673a5e2 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/1dc865f0fd50b5fa
copying build/lib/numdifftools/tests/.hypothesis/examples/1dc865f0fd50b5fa/dfd52267c7664222 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/1dc865f0fd50b5fa
copying build/lib/numdifftools/tests/.hypothesis/examples/1dc865f0fd50b5fa/47a2ceeba0a4f705 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/1dc865f0fd50b5fa
creating build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/9df7db3459a7ed10
copying build/lib/numdifftools/tests/.hypothesis/examples/9df7db3459a7ed10/9694c4ebd673a5e2 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/9df7db3459a7ed10
copying build/lib/numdifftools/tests/.hypothesis/examples/9df7db3459a7ed10/954c15e883872288 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/9df7db3459a7ed10
copying build/lib/numdifftools/tests/.hypothesis/examples/9df7db3459a7ed10/70f50246b94ee7f9 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/9df7db3459a7ed10
creating build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/b9d7c612ef592b6d
copying build/lib/numdifftools/tests/.hypothesis/examples/b9d7c612ef592b6d/6f5ad581d9e1ac8e -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/b9d7c612ef592b6d
copying build/lib/numdifftools/tests/.hypothesis/examples/b9d7c612ef592b6d/05fe405753166f12 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/b9d7c612ef592b6d
creating build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/28d5957029563d22
copying build/lib/numdifftools/tests/.hypothesis/examples/28d5957029563d22/d3399b7262fb56cb -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/28d5957029563d22
copying build/lib/numdifftools/tests/.hypothesis/examples/28d5957029563d22/e280ba6e173ce9fc -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/28d5957029563d22
copying build/lib/numdifftools/tests/.hypothesis/examples/28d5957029563d22/259137cb06d9bc03 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/28d5957029563d22
copying build/lib/numdifftools/tests/.hypothesis/examples/28d5957029563d22/1b5a1e2abd214df3 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/28d5957029563d22
copying build/lib/numdifftools/tests/.hypothesis/examples/28d5957029563d22/4ce5dcf5ebd60a8a -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/28d5957029563d22
copying build/lib/numdifftools/tests/.hypothesis/examples/28d5957029563d22/59ac11fd69182d95 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/28d5957029563d22
copying build/lib/numdifftools/tests/.hypothesis/examples/28d5957029563d22/862e06cec3606f35 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/28d5957029563d22
copying build/lib/numdifftools/tests/.hypothesis/examples/28d5957029563d22/a4fa647defa221e1 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/28d5957029563d22
copying build/lib/numdifftools/tests/.hypothesis/examples/28d5957029563d22/65b8a3a449a3badd -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/28d5957029563d22
creating build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/912c8d8a0c7bd924
copying build/lib/numdifftools/tests/.hypothesis/examples/912c8d8a0c7bd924/9694c4ebd673a5e2 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/912c8d8a0c7bd924
creating build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/098858f706727653
copying build/lib/numdifftools/tests/.hypothesis/examples/098858f706727653/77ce0377defbd11b -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/098858f706727653
copying build/lib/numdifftools/tests/.hypothesis/examples/098858f706727653/35d4bfdad8bf242c -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/098858f706727653
copying build/lib/numdifftools/tests/.hypothesis/examples/098858f706727653/67cca86b5ac9c5da -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/098858f706727653
copying build/lib/numdifftools/tests/.hypothesis/examples/098858f706727653/2e79183a247776d3 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/098858f706727653
copying build/lib/numdifftools/tests/.hypothesis/examples/098858f706727653/3255a3ef35a440d5 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/098858f706727653
copying build/lib/numdifftools/tests/.hypothesis/examples/098858f706727653/12be06ecb0ffddd7 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/098858f706727653
copying build/lib/numdifftools/tests/.hypothesis/examples/098858f706727653/36651b29b26eac06 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/098858f706727653
copying build/lib/numdifftools/tests/.hypothesis/examples/098858f706727653/fa99eceb6f18a9f1 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/098858f706727653
copying build/lib/numdifftools/tests/.hypothesis/examples/098858f706727653/a5e1ef4c8035ef42 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/098858f706727653
creating build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/7d0e27808cec7eef
copying build/lib/numdifftools/tests/.hypothesis/examples/7d0e27808cec7eef/6f5ad581d9e1ac8e -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/7d0e27808cec7eef
copying build/lib/numdifftools/tests/.hypothesis/examples/7d0e27808cec7eef/05fe405753166f12 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/7d0e27808cec7eef
creating build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/ab39b929c66f1b59
copying build/lib/numdifftools/tests/.hypothesis/examples/ab39b929c66f1b59/9694c4ebd673a5e2 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/ab39b929c66f1b59
copying build/lib/numdifftools/tests/.hypothesis/examples/ab39b929c66f1b59/c897a9ed7254ea86 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/ab39b929c66f1b59
copying build/lib/numdifftools/tests/.hypothesis/examples/ab39b929c66f1b59/80277b03576251bd -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/ab39b929c66f1b59
creating build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658
copying build/lib/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/d9338dcf9b6e5767 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658
copying build/lib/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/3a6edce824e507a0 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658
copying build/lib/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/d197269e0d6ab73a -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658
copying build/lib/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/a2acef61484d7517 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658
copying build/lib/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/f0c7a88ba4abc042 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658
copying build/lib/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/0fd1a64a73302e6c -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658
copying build/lib/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/461d8d5cc556f722 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658
copying build/lib/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/6809c0e16528e8cb -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658
copying build/lib/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/7781e043b9a859ac -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658
copying build/lib/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/80358849f3088a54 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658
copying build/lib/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/47d503eaf780da42 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658
copying build/lib/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/10aefc2c77cfa17e -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658
copying build/lib/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/d46aa63afe90bca0 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658
copying build/lib/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/2cd0a43d32e455a6 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658
copying build/lib/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/1fd05e3787b8bf92 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658
copying build/lib/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/b04415ed7259be76 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658
copying build/lib/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/d2dd13ebf11dae9b -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658
copying build/lib/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/12fd6d9b8dc25542 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658
copying build/lib/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/c00c683bb810716d -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658
copying build/lib/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/fccb843626863e7e -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658
creating build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/760724f18e8a290d
copying build/lib/numdifftools/tests/.hypothesis/examples/760724f18e8a290d/77ce0377defbd11b -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/760724f18e8a290d
copying build/lib/numdifftools/tests/.hypothesis/examples/760724f18e8a290d/2e79183a247776d3 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/760724f18e8a290d
creating build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/bb996a78fe73b0bf
copying build/lib/numdifftools/tests/.hypothesis/examples/bb996a78fe73b0bf/9694c4ebd673a5e2 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/bb996a78fe73b0bf
copying build/lib/numdifftools/tests/.hypothesis/examples/bb996a78fe73b0bf/4fd6faac3bc04d80 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/bb996a78fe73b0bf
copying build/lib/numdifftools/tests/.hypothesis/examples/bb996a78fe73b0bf/217b16b5ab8cc168 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/bb996a78fe73b0bf
creating build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/96ef27f8754e9ff9
copying build/lib/numdifftools/tests/.hypothesis/examples/96ef27f8754e9ff9/90de923a32f3f1f4 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/96ef27f8754e9ff9
creating build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/3771655f556da231
copying build/lib/numdifftools/tests/.hypothesis/examples/3771655f556da231/05fe405753166f12 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/3771655f556da231
copying build/lib/numdifftools/tests/.hypothesis/examples/3771655f556da231/e648bbc8ed2a3bb2 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/3771655f556da231
creating build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/a19bdbfc28ea66d9
copying build/lib/numdifftools/tests/.hypothesis/examples/a19bdbfc28ea66d9/9694c4ebd673a5e2 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/a19bdbfc28ea66d9
creating build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/be979d1cb823c3d6
copying build/lib/numdifftools/tests/.hypothesis/examples/be979d1cb823c3d6/e85d39e736a6dcf3 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/be979d1cb823c3d6
copying build/lib/numdifftools/tests/.hypothesis/examples/be979d1cb823c3d6/05fe405753166f12 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests/.hypothesis/examples/be979d1cb823c3d6
copying build/lib/numdifftools/tests/test_nd_algopy.py -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests
copying build/lib/numdifftools/tests/jacobian_run_times.png -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests
copying build/lib/numdifftools/tests/test_limits.py -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests
copying build/lib/numdifftools/tests/test_extrapolation.py -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests
copying build/lib/numdifftools/tests/hessian_run_times.png -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests
copying build/lib/numdifftools/tests/hamiltonian.py -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests
copying build/lib/numdifftools/tests/test_scripts.py -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests
copying build/lib/numdifftools/tests/travis_install.sh -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/tests
copying build/lib/numdifftools/hessian_run_times0.png -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools
copying build/lib/numdifftools/_find_default_scale.py -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools
copying build/lib/numdifftools/__init__.py -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools
creating build/bdist.macosx-10.6-x86_64/wheel/numdifftools/.hypothesis
creating build/bdist.macosx-10.6-x86_64/wheel/numdifftools/.hypothesis/examples
creating build/bdist.macosx-10.6-x86_64/wheel/numdifftools/.hypothesis/examples/812b033645bdb8f0
copying build/lib/numdifftools/.hypothesis/examples/812b033645bdb8f0/77ce0377defbd11b -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/.hypothesis/examples/812b033645bdb8f0
copying build/lib/numdifftools/.hypothesis/examples/812b033645bdb8f0/2e79183a247776d3 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/.hypothesis/examples/812b033645bdb8f0
creating build/bdist.macosx-10.6-x86_64/wheel/numdifftools/.hypothesis/examples/1dc865f0fd50b5fa
copying build/lib/numdifftools/.hypothesis/examples/1dc865f0fd50b5fa/9694c4ebd673a5e2 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/.hypothesis/examples/1dc865f0fd50b5fa
copying build/lib/numdifftools/.hypothesis/examples/1dc865f0fd50b5fa/d7945205d8932894 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/.hypothesis/examples/1dc865f0fd50b5fa
copying build/lib/numdifftools/.hypothesis/examples/1dc865f0fd50b5fa/8247342e137dbb80 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/.hypothesis/examples/1dc865f0fd50b5fa
creating build/bdist.macosx-10.6-x86_64/wheel/numdifftools/.hypothesis/examples/28d5957029563d22
copying build/lib/numdifftools/.hypothesis/examples/28d5957029563d22/d3399b7262fb56cb -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/.hypothesis/examples/28d5957029563d22
copying build/lib/numdifftools/.hypothesis/examples/28d5957029563d22/259137cb06d9bc03 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/.hypothesis/examples/28d5957029563d22
copying build/lib/numdifftools/.hypothesis/examples/28d5957029563d22/1276c6819565dfb6 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/.hypothesis/examples/28d5957029563d22
copying build/lib/numdifftools/.hypothesis/examples/28d5957029563d22/21ec73031e00aac0 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/.hypothesis/examples/28d5957029563d22
copying build/lib/numdifftools/.hypothesis/examples/28d5957029563d22/a4fa647defa221e1 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/.hypothesis/examples/28d5957029563d22
copying build/lib/numdifftools/.hypothesis/examples/28d5957029563d22/2d558a5667650519 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/.hypothesis/examples/28d5957029563d22
creating build/bdist.macosx-10.6-x86_64/wheel/numdifftools/.hypothesis/examples/912c8d8a0c7bd924
copying build/lib/numdifftools/.hypothesis/examples/912c8d8a0c7bd924/9694c4ebd673a5e2 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/.hypothesis/examples/912c8d8a0c7bd924
creating build/bdist.macosx-10.6-x86_64/wheel/numdifftools/.hypothesis/examples/098858f706727653
copying build/lib/numdifftools/.hypothesis/examples/098858f706727653/77ce0377defbd11b -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/.hypothesis/examples/098858f706727653
copying build/lib/numdifftools/.hypothesis/examples/098858f706727653/35d4bfdad8bf242c -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/.hypothesis/examples/098858f706727653
copying build/lib/numdifftools/.hypothesis/examples/098858f706727653/67cca86b5ac9c5da -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/.hypothesis/examples/098858f706727653
copying build/lib/numdifftools/.hypothesis/examples/098858f706727653/2e79183a247776d3 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/.hypothesis/examples/098858f706727653
copying build/lib/numdifftools/.hypothesis/examples/098858f706727653/36651b29b26eac06 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/.hypothesis/examples/098858f706727653
copying build/lib/numdifftools/.hypothesis/examples/098858f706727653/957276fd2caff088 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/.hypothesis/examples/098858f706727653
copying build/lib/numdifftools/.hypothesis/examples/098858f706727653/81526fe8c00ba2ed -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/.hypothesis/examples/098858f706727653
creating build/bdist.macosx-10.6-x86_64/wheel/numdifftools/.hypothesis/examples/7d0e27808cec7eef
copying build/lib/numdifftools/.hypothesis/examples/7d0e27808cec7eef/6f5ad581d9e1ac8e -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/.hypothesis/examples/7d0e27808cec7eef
copying build/lib/numdifftools/.hypothesis/examples/7d0e27808cec7eef/05fe405753166f12 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/.hypothesis/examples/7d0e27808cec7eef
creating build/bdist.macosx-10.6-x86_64/wheel/numdifftools/.hypothesis/examples/760724f18e8a290d
copying build/lib/numdifftools/.hypothesis/examples/760724f18e8a290d/77ce0377defbd11b -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/.hypothesis/examples/760724f18e8a290d
copying build/lib/numdifftools/.hypothesis/examples/760724f18e8a290d/2e79183a247776d3 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/.hypothesis/examples/760724f18e8a290d
creating build/bdist.macosx-10.6-x86_64/wheel/numdifftools/.hypothesis/examples/bb996a78fe73b0bf
copying build/lib/numdifftools/.hypothesis/examples/bb996a78fe73b0bf/9694c4ebd673a5e2 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/.hypothesis/examples/bb996a78fe73b0bf
copying build/lib/numdifftools/.hypothesis/examples/bb996a78fe73b0bf/850d364ea5813deb -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/.hypothesis/examples/bb996a78fe73b0bf
copying build/lib/numdifftools/.hypothesis/examples/bb996a78fe73b0bf/217b16b5ab8cc168 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/.hypothesis/examples/bb996a78fe73b0bf
creating build/bdist.macosx-10.6-x86_64/wheel/numdifftools/.hypothesis/examples/be979d1cb823c3d6
copying build/lib/numdifftools/.hypothesis/examples/be979d1cb823c3d6/a0687edc1f00aae4 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/.hypothesis/examples/be979d1cb823c3d6
copying build/lib/numdifftools/.hypothesis/examples/be979d1cb823c3d6/05fe405753166f12 -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools/.hypothesis/examples/be979d1cb823c3d6
copying build/lib/numdifftools/core.py -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools
copying build/lib/numdifftools/2.session -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools
copying build/lib/numdifftools/profile_numdifftools.py.profile -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools
copying build/lib/numdifftools/info.py.bak -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools
copying build/lib/numdifftools/profile_numdifftools.py -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools
copying build/lib/numdifftools/jacobian_run_times.png -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools
copying build/lib/numdifftools/step_generators.py -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools
copying build/lib/numdifftools/jacobian_errors0.png -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools
copying build/lib/numdifftools/numdifftools.prj -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools
copying build/lib/numdifftools/hessian_run_times.png -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools
copying build/lib/numdifftools/__init__.py_new -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools
copying build/lib/numdifftools/nd_statsmodels.py -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools
copying build/lib/numdifftools/testing.py -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools
copying build/lib/numdifftools/example_functions.py -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools
copying build/lib/numdifftools/info.py -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools
copying build/lib/numdifftools/__init__.py.bak -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools
copying build/lib/numdifftools/multicomplex.py -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools
copying build/lib/numdifftools/nd_scipy.py -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools
copying build/lib/numdifftools/extrapolation.py -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools
copying build/lib/numdifftools/profiletools.py -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools
copying build/lib/numdifftools/testing.py.lprof -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools
copying build/lib/numdifftools/finite_difference.py -> build/bdist.macosx-10.6-x86_64/wheel/numdifftools
running install_egg_info
Copying src/numdifftools.egg-info to build/bdist.macosx-10.6-x86_64/wheel/numdifftools-0.9.39-py3.8.egg-info
running install_scripts
creating build/bdist.macosx-10.6-x86_64/wheel/numdifftools-0.9.39.dist-info/WHEEL
creating 'dist/numdifftools-0.9.39-py2.py3-none-any.whl' and adding 'build/bdist.macosx-10.6-x86_64/wheel' to it
adding 'numdifftools/2.session'
adding 'numdifftools/__init__.py'
adding 'numdifftools/__init__.py.bak'
adding 'numdifftools/__init__.py_new'
adding 'numdifftools/_find_default_scale.py'
adding 'numdifftools/core.py'
adding 'numdifftools/core.py.profile'
adding 'numdifftools/example_functions.py'
adding 'numdifftools/extrapolation.py'
adding 'numdifftools/finite_difference.py'
adding 'numdifftools/fornberg.py'
adding 'numdifftools/hessian_errors.png'
adding 'numdifftools/hessian_errors0.png'
adding 'numdifftools/hessian_run_times.png'
adding 'numdifftools/hessian_run_times0.png'
adding 'numdifftools/info.py'
adding 'numdifftools/info.py.bak'
adding 'numdifftools/jacobian_errors.png'
adding 'numdifftools/jacobian_errors0.png'
adding 'numdifftools/jacobian_run_times.png'
adding 'numdifftools/jacobian_run_times0.png'
adding 'numdifftools/limits.py'
adding 'numdifftools/multicomplex.py'
adding 'numdifftools/nd_algopy.py'
adding 'numdifftools/nd_scipy.py'
adding 'numdifftools/nd_statsmodels.py'
adding 'numdifftools/numdifftools.prj'
adding 'numdifftools/profile_numdifftools.py'
adding 'numdifftools/profile_numdifftools.py.profile'
adding 'numdifftools/profiletools.py'
adding 'numdifftools/run_benchmark.py'
adding 'numdifftools/step_generators.py'
adding 'numdifftools/testing.py'
adding 'numdifftools/testing.py.lprof'
adding 'numdifftools/.hypothesis/examples/098858f706727653/2e79183a247776d3'
adding 'numdifftools/.hypothesis/examples/098858f706727653/35d4bfdad8bf242c'
adding 'numdifftools/.hypothesis/examples/098858f706727653/36651b29b26eac06'
adding 'numdifftools/.hypothesis/examples/098858f706727653/67cca86b5ac9c5da'
adding 'numdifftools/.hypothesis/examples/098858f706727653/77ce0377defbd11b'
adding 'numdifftools/.hypothesis/examples/098858f706727653/81526fe8c00ba2ed'
adding 'numdifftools/.hypothesis/examples/098858f706727653/957276fd2caff088'
adding 'numdifftools/.hypothesis/examples/1dc865f0fd50b5fa/8247342e137dbb80'
adding 'numdifftools/.hypothesis/examples/1dc865f0fd50b5fa/9694c4ebd673a5e2'
adding 'numdifftools/.hypothesis/examples/1dc865f0fd50b5fa/d7945205d8932894'
adding 'numdifftools/.hypothesis/examples/28d5957029563d22/1276c6819565dfb6'
adding 'numdifftools/.hypothesis/examples/28d5957029563d22/21ec73031e00aac0'
adding 'numdifftools/.hypothesis/examples/28d5957029563d22/259137cb06d9bc03'
adding 'numdifftools/.hypothesis/examples/28d5957029563d22/2d558a5667650519'
adding 'numdifftools/.hypothesis/examples/28d5957029563d22/a4fa647defa221e1'
adding 'numdifftools/.hypothesis/examples/28d5957029563d22/d3399b7262fb56cb'
adding 'numdifftools/.hypothesis/examples/760724f18e8a290d/2e79183a247776d3'
adding 'numdifftools/.hypothesis/examples/760724f18e8a290d/77ce0377defbd11b'
adding 'numdifftools/.hypothesis/examples/7d0e27808cec7eef/05fe405753166f12'
adding 'numdifftools/.hypothesis/examples/7d0e27808cec7eef/6f5ad581d9e1ac8e'
adding 'numdifftools/.hypothesis/examples/812b033645bdb8f0/2e79183a247776d3'
adding 'numdifftools/.hypothesis/examples/812b033645bdb8f0/77ce0377defbd11b'
adding 'numdifftools/.hypothesis/examples/912c8d8a0c7bd924/9694c4ebd673a5e2'
adding 'numdifftools/.hypothesis/examples/bb996a78fe73b0bf/217b16b5ab8cc168'
adding 'numdifftools/.hypothesis/examples/bb996a78fe73b0bf/850d364ea5813deb'
adding 'numdifftools/.hypothesis/examples/bb996a78fe73b0bf/9694c4ebd673a5e2'
adding 'numdifftools/.hypothesis/examples/be979d1cb823c3d6/05fe405753166f12'
adding 'numdifftools/.hypothesis/examples/be979d1cb823c3d6/a0687edc1f00aae4'
adding 'numdifftools/tests/__init__.py'
adding 'numdifftools/tests/conftest.py'
adding 'numdifftools/tests/hamiltonian.py'
adding 'numdifftools/tests/hessian_errors.png'
adding 'numdifftools/tests/hessian_run_times.png'
adding 'numdifftools/tests/jacobian_errors.png'
adding 'numdifftools/tests/jacobian_run_times.png'
adding 'numdifftools/tests/test_example_functions.py'
adding 'numdifftools/tests/test_extrapolation.py'
adding 'numdifftools/tests/test_fornberg.py'
adding 'numdifftools/tests/test_limits.py'
adding 'numdifftools/tests/test_multicomplex.py'
adding 'numdifftools/tests/test_nd_algopy.py'
adding 'numdifftools/tests/test_numdifftools.py'
adding 'numdifftools/tests/test_scripts.py'
adding 'numdifftools/tests/test_step_generators.py'
adding 'numdifftools/tests/test_wprofiletools.py'
adding 'numdifftools/tests/travis_install.sh'
adding 'numdifftools/tests/.hypothesis/examples/098858f706727653/12be06ecb0ffddd7'
adding 'numdifftools/tests/.hypothesis/examples/098858f706727653/2e79183a247776d3'
adding 'numdifftools/tests/.hypothesis/examples/098858f706727653/3255a3ef35a440d5'
adding 'numdifftools/tests/.hypothesis/examples/098858f706727653/35d4bfdad8bf242c'
adding 'numdifftools/tests/.hypothesis/examples/098858f706727653/36651b29b26eac06'
adding 'numdifftools/tests/.hypothesis/examples/098858f706727653/67cca86b5ac9c5da'
adding 'numdifftools/tests/.hypothesis/examples/098858f706727653/77ce0377defbd11b'
adding 'numdifftools/tests/.hypothesis/examples/098858f706727653/a5e1ef4c8035ef42'
adding 'numdifftools/tests/.hypothesis/examples/098858f706727653/fa99eceb6f18a9f1'
adding 'numdifftools/tests/.hypothesis/examples/1dc865f0fd50b5fa/47a2ceeba0a4f705'
adding 'numdifftools/tests/.hypothesis/examples/1dc865f0fd50b5fa/9694c4ebd673a5e2'
adding 'numdifftools/tests/.hypothesis/examples/1dc865f0fd50b5fa/dfd52267c7664222'
adding 'numdifftools/tests/.hypothesis/examples/28d5957029563d22/1b5a1e2abd214df3'
adding 'numdifftools/tests/.hypothesis/examples/28d5957029563d22/259137cb06d9bc03'
adding 'numdifftools/tests/.hypothesis/examples/28d5957029563d22/4ce5dcf5ebd60a8a'
adding 'numdifftools/tests/.hypothesis/examples/28d5957029563d22/59ac11fd69182d95'
adding 'numdifftools/tests/.hypothesis/examples/28d5957029563d22/65b8a3a449a3badd'
adding 'numdifftools/tests/.hypothesis/examples/28d5957029563d22/862e06cec3606f35'
adding 'numdifftools/tests/.hypothesis/examples/28d5957029563d22/a4fa647defa221e1'
adding 'numdifftools/tests/.hypothesis/examples/28d5957029563d22/d3399b7262fb56cb'
adding 'numdifftools/tests/.hypothesis/examples/28d5957029563d22/e280ba6e173ce9fc'
adding 'numdifftools/tests/.hypothesis/examples/3771655f556da231/05fe405753166f12'
adding 'numdifftools/tests/.hypothesis/examples/3771655f556da231/e648bbc8ed2a3bb2'
adding 'numdifftools/tests/.hypothesis/examples/760724f18e8a290d/2e79183a247776d3'
adding 'numdifftools/tests/.hypothesis/examples/760724f18e8a290d/77ce0377defbd11b'
adding 'numdifftools/tests/.hypothesis/examples/76834f2c600f7c98/05fe405753166f12'
adding 'numdifftools/tests/.hypothesis/examples/76834f2c600f7c98/9c7be657061ccb36'
adding 'numdifftools/tests/.hypothesis/examples/7d0e27808cec7eef/05fe405753166f12'
adding 'numdifftools/tests/.hypothesis/examples/7d0e27808cec7eef/6f5ad581d9e1ac8e'
adding 'numdifftools/tests/.hypothesis/examples/812b033645bdb8f0/77ce0377defbd11b'
adding 'numdifftools/tests/.hypothesis/examples/8afdf883123ee76b/05fe405753166f12'
adding 'numdifftools/tests/.hypothesis/examples/8afdf883123ee76b/6cfdb69d15833f92'
adding 'numdifftools/tests/.hypothesis/examples/912c8d8a0c7bd924/9694c4ebd673a5e2'
adding 'numdifftools/tests/.hypothesis/examples/96ef27f8754e9ff9/90de923a32f3f1f4'
adding 'numdifftools/tests/.hypothesis/examples/9df7db3459a7ed10/70f50246b94ee7f9'
adding 'numdifftools/tests/.hypothesis/examples/9df7db3459a7ed10/954c15e883872288'
adding 'numdifftools/tests/.hypothesis/examples/9df7db3459a7ed10/9694c4ebd673a5e2'
adding 'numdifftools/tests/.hypothesis/examples/a19bdbfc28ea66d9/9694c4ebd673a5e2'
adding 'numdifftools/tests/.hypothesis/examples/ab39b929c66f1b59/80277b03576251bd'
adding 'numdifftools/tests/.hypothesis/examples/ab39b929c66f1b59/9694c4ebd673a5e2'
adding 'numdifftools/tests/.hypothesis/examples/ab39b929c66f1b59/c897a9ed7254ea86'
adding 'numdifftools/tests/.hypothesis/examples/b12e13006eb3110f/05fe405753166f12'
adding 'numdifftools/tests/.hypothesis/examples/b12e13006eb3110f/9c7be657061ccb36'
adding 'numdifftools/tests/.hypothesis/examples/b9d7c612ef592b6d/05fe405753166f12'
adding 'numdifftools/tests/.hypothesis/examples/b9d7c612ef592b6d/6f5ad581d9e1ac8e'
adding 'numdifftools/tests/.hypothesis/examples/bb996a78fe73b0bf/217b16b5ab8cc168'
adding 'numdifftools/tests/.hypothesis/examples/bb996a78fe73b0bf/4fd6faac3bc04d80'
adding 'numdifftools/tests/.hypothesis/examples/bb996a78fe73b0bf/9694c4ebd673a5e2'
adding 'numdifftools/tests/.hypothesis/examples/be979d1cb823c3d6/05fe405753166f12'
adding 'numdifftools/tests/.hypothesis/examples/be979d1cb823c3d6/e85d39e736a6dcf3'
adding 'numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/0fd1a64a73302e6c'
adding 'numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/10aefc2c77cfa17e'
adding 'numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/12fd6d9b8dc25542'
adding 'numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/1fd05e3787b8bf92'
adding 'numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/2cd0a43d32e455a6'
adding 'numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/3a6edce824e507a0'
adding 'numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/461d8d5cc556f722'
adding 'numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/47d503eaf780da42'
adding 'numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/6809c0e16528e8cb'
adding 'numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/7781e043b9a859ac'
adding 'numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/80358849f3088a54'
adding 'numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/a2acef61484d7517'
adding 'numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/b04415ed7259be76'
adding 'numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/c00c683bb810716d'
adding 'numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/d197269e0d6ab73a'
adding 'numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/d2dd13ebf11dae9b'
adding 'numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/d46aa63afe90bca0'
adding 'numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/d9338dcf9b6e5767'
adding 'numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/f0c7a88ba4abc042'
adding 'numdifftools/tests/.hypothesis/examples/e9b7fdb748f54658/fccb843626863e7e'
adding 'numdifftools-0.9.39.dist-info/LICENSE.txt'
adding 'numdifftools-0.9.39.dist-info/METADATA'
adding 'numdifftools-0.9.39.dist-info/WHEEL'
adding 'numdifftools-0.9.39.dist-info/top_level.txt'
adding 'numdifftools-0.9.39.dist-info/RECORD'
removing build/bdist.macosx-10.6-x86_64/wheel
Finished executing setuptoolsBuildPhase
@nix { "action": "setPhase", "phase": "installPhase" }
installing
Executing pipInstallPhase
/private/tmp/nix-build-python3.8-numdifftools-0.9.39.drv-0/numdifftools-0.9.39/dist /private/tmp/nix-build-python3.8-numdifftools-0.9.39.drv-0/numdifftools-0.9.39
[33mDEPRECATION: The -b/--build/--build-dir/--build-directory option is deprecated. pip 20.3 will remove support for this functionality. A possible replacement is use the TMPDIR/TEMP/TMP environment variable, possibly combined with --no-clean. You can find discussion regarding this at https://github.com/pypa/pip/issues/8333.[0m
Processing ./numdifftools-0.9.39-py2.py3-none-any.whl
Installing collected packages: numdifftools
Successfully installed numdifftools-0.9.39
/private/tmp/nix-build-python3.8-numdifftools-0.9.39.drv-0/numdifftools-0.9.39
Finished executing pipInstallPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
strip is /nix/store/l5707pca91sq99fd5fq4x84302zssyjj-cctools-binutils-darwin-949.0.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/h2gycqflyx44c9if4z66pvyija7zg9nm-python3.8-numdifftools-0.9.39/lib 
patching script interpreter paths in /nix/store/h2gycqflyx44c9if4z66pvyija7zg9nm-python3.8-numdifftools-0.9.39
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
@nix { "action": "setPhase", "phase": "installCheckPhase" }
running install tests
no Makefile or custom installCheckPhase, doing nothing
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
pytestCheckPhase
Executing pytestCheckPhase
/nix/store/0jp149x705q6anzgzlh9zy99qg8w10hh-python3.8-pep8-1.7.1/lib/python3.8/site-packages/pep8.py:110: FutureWarning: Possible nested set at position 1
  EXTRANEOUS_WHITESPACE_REGEX = re.compile(r'[[({] | []}),;:]')
[1m============================= test session starts ==============================[0m
platform darwin -- Python 3.8.6, pytest-5.4.3, py-1.9.0, pluggy-0.13.1
rootdir: /private/tmp/nix-build-python3.8-numdifftools-0.9.39.drv-0/numdifftools-0.9.39, inifile: setup.cfg
plugins: hypothesis-5.30.0, pep8-1.0.6
[1mcollecting ... [0m[1m
collecting 2 items                                                             [0m[1m
collecting 3 items                                                             [0m[1m
collecting 30 items                                                            [0m[1m
collecting 33 items                                                            [0m[1m
collecting 33 items                                                            [0m[1m
collected 186 items                                                            [0m

__init__.py [32m.[0m2020-11-25 11:35:04.887 python3.8[21418:2330874] *** Terminating app due to uncaught exception 'NSInternalInconsistencyException', reason: 'Critical error: required built-in appearance SystemAppearance not found'
*** First throw call stack:
(
	0   CoreFoundation                      0x00007fff337b8727 __exceptionPreprocess + 250
	1   libobjc.A.dylib                     0x00007fff6c6c0a9e objc_exception_throw + 48
	2   CoreFoundation                      0x00007fff337b8585 +[NSException raise:format:] + 181
	3   libdispatch.dylib                   0x00007fff6d807658 _dispatch_client_callout + 8
	4   libdispatch.dylib                   0x00007fff6d8087de _dispatch_once_callout + 20
	5   AppKit                              0x00007fff30961fda +[NSAppearance _initializeCoreUI] + 35
	6   AppKit                              0x00007fff3098737d +[NSAppearance _aquaAppearance] + 51
	7   AppKit                              0x00007fff30961964 +[NSAppearance appearanceNamed:] + 21
	8   AppKit                              0x00007fff309616b3 _NSAppearanceCurrentSystemAppearance + 178
	9   AppKit                              0x00007fff30961486 -[NSSystemAppearanceProxy init] + 81
	10  AppKit                              0x00007fff3096142c __38+[NSSystemAppearanceProxy systemProxy]_block_invoke + 24
	11  libdispatch.dylib                   0x00007fff6d807658 _dispatch_client_callout + 8
	12  libdispatch.dylib                   0x00007fff6d8087de _dispatch_once_callout + 20
	13  AppKit                              0x00007fff30961412 +[NSSystemAppearanceProxy systemProxy] + 42
	14  AppKit                              0x00007fff309613be -[NSApplication(NSApplicationAppearance_Internal) _registerForAppearanceNotifications] + 34
	15  AppKit                              0x00007fff3095eee5 -[NSApplication init] + 669
	16  AppKit                              0x00007fff3095e9e9 +[NSApplication sharedApplication] + 123
	17  _macosx.cpython-38-darwin.so        0x000000010abdbfa9 FigureCanvas_new + 57
	18  libpython3.8.dylib                  0x0000000101bacfdc type_call + 44
	19  libpython3.8.dylib                  0x0000000101b52a16 _PyObject_MakeTpCall + 374
	20  libpython3.8.dylib                  0x0000000101c3f73f call_function + 575
	21  libpython3.8.dylib                  0x0000000101c3c373 _PyEval_EvalFrameDefault + 28915
	22  libpython3.8.dylib                  0x0000000101b534dd function_code_fastcall + 253
	23  libpython3.8.dylib                  0x0000000101b56118 method_vectorcall + 168
	24  libpython3.8.dylib                  0x0000000101c3f662 call_function + 354
	25  libpython3.8.dylib                  0x0000000101c3c373 _PyEval_EvalFrameDefault + 28915
	26  libpython3.8.dylib                  0x0000000101c4085e _PyEval_EvalCodeWithName + 3470
	27  libpython3.8.dylib                  0x0000000101b53660 _PyFunction_Vectorcall + 256
	28  libpython3.8.dylib                  0x0000000101b56206 method_vectorcall + 406
	29  libpython3.8.dylib                  0x0000000101b52dba PyVectorcall_Call + 122
	30  libpython3.8.dylib                  0x0000000101c3c65b _PyEval_EvalFrameDefault + 29659
	31  libpython3.8.dylib                  0x0000000101c4085e _PyEval_EvalCodeWithName + 3470
	32  libpython3.8.dylib                  0x0000000101b53660 _PyFunction_Vectorcall + 256
	33  libpython3.8.dylib                  0x0000000101b52dba PyVectorcall_Call + 122
	34  libpython3.8.dylib                  0x0000000101c3c65b _PyEval_EvalFrameDefault + 29659
	35  libpython3.8.dylib                  0x0000000101c4085e _PyEval_EvalCodeWithName + 3470
	36  libpython3.8.dylib                  0x0000000101b53660 _PyFunction_Vectorcall + 256
	37  libpython3.8.dylib                  0x0000000101c3f662 call_function + 354
	38  libpython3.8.dylib                  0x0000000101c3c410 _PyEval_EvalFrameDefault + 29072
	39  libpython3.8.dylib                  0x0000000101b534dd function_code_fastcall + 253
	40  libpython3.8.dylib                  0x0000000101c3f662 call_function + 354
	41  libpython3.8.dylib                  0x0000000101c3c410 _PyEval_EvalFrameDefault + 29072
	42  libpython3.8.dylib                  0x0000000101c4085e _PyEval_EvalCodeWithName + 3470
	43  libpython3.8.dylib                  0x0000000101b53660 _PyFunction_Vectorcall + 256
	44  libpython3.8.dylib                  0x0000000101c3f662 call_function + 354
	45  libpython3.8.dylib                  0x0000000101c3c410 _PyEval_EvalFrameDefault + 29072
	46  libpython3.8.dylib                  0x0000000101c4085e _PyEval_EvalCodeWithName + 3470
	47  libpython3.8.dylib                  0x0000000101b53660 _PyFunction_Vectorcall + 256
	48  libpython3.8.dylib                  0x0000000101c3f662 call_function + 354
	49  libpython3.8.dylib                  0x0000000101c3c373 _PyEval_EvalFrameDefault + 28915
	50  libpython3.8.dylib                  0x0000000101c4085e _PyEval_EvalCodeWithName + 3470
	51  libpython3.8.dylib                  0x0000000101c351e0 PyEval_EvalCode + 48
	52  libpython3.8.dylib                  0x0000000101c3234f builtin_exec + 719
	53  libpython3.8.dylib                  0x0000000101b95d71 cfunction_vectorcall_FASTCALL + 177
	54  libpython3.8.dylib                  0x0000000101c3f662 call_function + 354
	55  libpython3.8.dylib                  0x0000000101c3c410 _PyEval_EvalFrameDefault + 29072
	56  libpython3.8.dylib                  0x0000000101b534dd function_code_fastcall + 253
	57  libpython3.8.dylib                  0x0000000101c3f662 call_function + 354
	58  libpython3.8.dylib                  0x0000000101c3c356 _PyEval_EvalFrameDefault + 28886
	59  libpython3.8.dylib                  0x0000000101c4085e _PyEval_EvalCodeWithName + 3470
	60  libpython3.8.dylib                  0x0000000101b53660 _PyFunction_Vectorcall + 256
	61  libpython3.8.dylib                  0x0000000101c3f662 call_function + 354
	62  libpython3.8.dylib                  0x0000000101c3c373 _PyEval_EvalFrameDefault + 28915
	63  libpython3.8.dylib                  0x0000000101c4085e _PyEval_EvalCodeWithName + 3470
	64  libpython3.8.dylib                  0x0000000101b53660 _PyFunction_Vectorcall + 256
	65  libpython3.8.dylib                  0x0000000101b56118 method_vectorcall + 168
	66  libpython3.8.dylib                  0x0000000101c3f662 call_function + 354
	67  libpython3.8.dylib                  0x0000000101c3c4b3 _PyEval_EvalFrameDefault + 29235
	68  libpython3.8.dylib                  0x0000000101b534dd function_code_fastcall + 253
	69  libpython3.8.dylib                  0x0000000101c3f662 call_function + 354
	70  libpython3.8.dylib                  0x0000000101c3c356 _PyEval_EvalFrameDefault + 28886
	71  libpython3.8.dylib                  0x0000000101b534dd function_code_fastcall + 253
	72  libpython3.8.dylib                  0x0000000101b52dba PyVectorcall_Call + 122
	73  libpython3.8.dylib                  0x0000000101c3c65b _PyEval_EvalFrameDefault + 29659
	74  libpython3.8.dylib                  0x0000000101c4085e _PyEval_EvalCodeWithName + 3470
	75  libpython3.8.dylib                  0x0000000101b53660 _PyFunction_Vectorcall + 256
	76  libpython3.8.dylib                  0x0000000101c3f662 call_function + 354
	77  libpython3.8.dylib                  0x0000000101c3c4b3 _PyEval_EvalFrameDefault + 29235
	78  libpython3.8.dylib                  0x0000000101c4085e _PyEval_EvalCodeWithName + 3470
	79  libpython3.8.dylib                  0x0000000101b53660 _PyFunction_Vectorcall + 256
	80  libpython3.8.dylib                  0x0000000101c3f662 call_function + 354
	81  libpython3.8.dylib                  0x0000000101c3c373 _PyEval_EvalFrameDefault + 28915
	82  libpython3.8.dylib                  0x0000000101b534dd function_code_fastcall + 253
	83  libpython3.8.dylib                  0x0000000101b56118 method_vectorcall + 168
	84  libpython3.8.dylib                  0x0000000101c3f662 call_function + 354
	85  libpython3.8.dylib                  0x0000000101c3c373 _PyEval_EvalFrameDefault + 28915
	86  libpython3.8.dylib                  0x0000000101c4085e _PyEval_EvalCodeWithName + 3470
	87  libpython3.8.dylib                  0x0000000101b53660 _PyFunction_Vectorcall + 256
	88  libpython3.8.dylib                  0x0000000101b52792 _PyObject_FastCallDict + 146
	89  libpython3.8.dylib                  0x0000000101b540f6 _PyObject_Call_Prepend + 150
	90  libpython3.8.dylib                  0x0000000101bb090b slot_tp_call + 171
	91  libpython3.8.dylib                  0x0000000101b52f4b PyObject_Call + 171
	92  libpython3.8.dylib                  0x0000000101c3c65b _PyEval_EvalFrameDefault + 29659
	93  libpython3.8.dylib                  0x0000000101c4085e _PyEval_EvalCodeWithName + 3470
	94  libpython3.8.dylib                  0x0000000101b53660 _PyFunction_Vectorcall + 256
	95  libpython3.8.dylib                  0x0000000101c3f662 call_function + 354
	96  libpython3.8.dylib                  0x0000000101c3c410 _PyEval_EvalFrameDefault + 29072
	97  libpython3.8.dylib                  0x0000000101c4085e _PyEval_EvalCodeWithName + 3470
	98  libpython3.8.dylib                  0x0000000101b53660 _PyFunction_Vectorcall + 256
	99  libpython3.8.dylib                  0x0000000101b56118 method_vectorcall + 168
	100 libpython3.8.dylib                  0x0000000101c3f662 call_function + 354
	101 libpython3.8.dylib                  0x0000000101c3c4b3 _PyEval_EvalFrameDefault + 29235
	102 libpython3.8.dylib                  0x0000000101c4085e _PyEval_EvalCodeWithName + 3470
	103 libpython3.8.dylib                  0x0000000101b53660 _PyFunction_Vectorcall + 256
	104 libpython3.8.dylib                  0x0000000101b52dba PyVectorcall_Call + 122
	105 libpython3.8.dylib                  0x0000000101c3c65b _PyEval_EvalFrameDefault + 29659
	106 libpython3.8.dylib                  0x0000000101c4085e _PyEval_EvalCodeWithName + 3470
	107 libpython3.8.dylib                  0x0000000101b53660 _PyFunction_Vectorcall + 256
	108 libpython3.8.dylib                  0x0000000101c3f662 call_function + 354
	109 libpython3.8.dylib                  0x0000000101c3c410 _PyEval_EvalFrameDefault + 29072
	110 libpython3.8.dylib                  0x0000000101c4085e _PyEval_EvalCodeWithName + 3470
	111 libpython3.8.dylib                  0x0000000101b53660 _PyFunction_Vectorcall + 256
	112 libpython3.8.dylib                  0x0000000101c3f662 call_function + 354
	113 libpython3.8.dylib                  0x0000000101c3c4b3 _PyEval_EvalFrameDefault + 29235
	114 libpython3.8.dylib                  0x0000000101b534dd function_code_fastcall + 253
	115 libpython3.8.dylib                  0x0000000101b52dba PyVectorcall_Call + 122
	116 libpython3.8.dylib                  0x0000000101c3c65b _PyEval_EvalFrameDefault + 29659
	117 libpython3.8.dylib                  0x0000000101c4085e _PyEval_EvalCodeWithName + 3470
	118 libpython3.8.dylib                  0x0000000101b53660 _PyFunction_Vectorcall + 256
	119 libpython3.8.dylib                  0x0000000101c3f662 call_function + 354
	120 libpython3.8.dylib                  0x0000000101c3c4b3 _PyEval_EvalFrameDefault + 29235
	121 libpython3.8.dylib                  0x0000000101c4085e _PyEval_EvalCodeWithName + 3470
	122 libpython3.8.dylib                  0x0000000101b53660 _PyFunction_Vectorcall + 256
	123 libpython3.8.dylib                  0x0000000101c3f662 call_function + 354
	124 libpython3.8.dylib                  0x0000000101c3c373 _PyEval_EvalFrameDefault + 28915
	125 libpython3.8.dylib                  0x0000000101b534dd function_code_fastcall + 253
	126 libpython3.8.dylib                  0x0000000101b56118 method_vectorcall + 168
	127 libpython3.8.dylib                  0x0000000101c3f662 call_function + 354
	128 libpython3.8.dylib                  0x0000000101c3c373 _PyEval_EvalFrameDefault + 28915
	129 libpython3.8.dylib                  0x0000000101c4085e _PyEval_EvalCodeWithName + 3470
	130 libpython3.8.dylib                  0x0000000101b53660 _PyFunction_Vectorcall + 256
	131 libpython3.8.dylib                  0x0000000101b52792 _PyObject_FastCallDict + 146
	132 libpython3.8.dylib                  0x0000000101b540f6 _PyObject_Call_Prepend + 150
	133 libpython3.8.dylib                  0x0000000101bb090b slot_tp_call + 171
	134 libpython3.8.dylib                  0x0000000101b52a16 _PyObject_MakeTpCall + 374
	135 libpython3.8.dylib                  0x0000000101c3f73f call_function + 575
	136 libpython3.8.dylib                  0x0000000101c3c4b3 _PyEval_EvalFrameDefault + 29235
	137 libpython3.8.dylib                  0x0000000101b534dd function_code_fastcall + 253
	138 libpython3.8.dylib                  0x0000000101b52dba PyVectorcall_Call + 122
	139 libpython3.8.dylib                  0x0000000101c3c65b _PyEval_EvalFrameDefault + 29659
	140 libpython3.8.dylib                  0x0000000101c4085e _PyEval_EvalCodeWithName + 3470
	141 libpython3.8.dylib                  0x0000000101b53660 _PyFunction_Vectorcall + 256
	142 libpython3.8.dylib                  0x0000000101c3f662 call_function + 354
	143 libpython3.8.dylib                  0x0000000101c3c4b3 _PyEval_EvalFrameDefault + 29235
	144 libpython3.8.dylib                  0x0000000101c4085e _PyEval_EvalCodeWithName + 3470
	145 libpython3.8.dylib                  0x0000000101b53660 _PyFunction_Vectorcall + 256
	146 libpython3.8.dylib                  0x0000000101c3f662 call_function + 354
	147 libpython3.8.dylib                  0x0000000101c3c373 _PyEval_EvalFrameDefault + 28915
	148 libpython3.8.dylib                  0x0000000101b534dd function_code_fastcall + 253
	149 libpython3.8.dylib                  0x0000000101b56118 method_vectorcall + 168
	150 libpython3.8.dylib                  0x0000000101c3f662 call_function + 354
	151 libpython3.8.dylib                  0x0000000101c3c373 _PyEval_EvalFrameDefault + 28915
	152 libpython3.8.dylib                  0x0000000101c4085e _PyEval_EvalCodeWithName + 3470
	153 libpython3.8.dylib                  0x0000000101b53660 _PyFunction_Vectorcall + 256
	154 libpython3.8.dylib                  0x0000000101b52792 _PyObject_FastCallDict + 146
	155 libpython3.8.dylib                  0x0000000101b540f6 _PyObject_Call_Prepend + 150
	156 libpython3.8.dylib                  0x0000000101bb090b slot_tp_call + 171
	157 libpython3.8.dylib                  0x0000000101b52a16 _PyObject_MakeTpCall + 374
	158 libpython3.8.dylib                  0x0000000101c3f73f call_function + 575
	159 libpython3.8.dylib                  0x0000000101c3c4b3 _PyEval_EvalFrameDefault + 29235
	160 libpython3.8.dylib                  0x0000000101b534dd function_code_fastcall + 253
	161 libpython3.8.dylib                  0x0000000101c3f662 call_function + 354
	162 libpython3.8.dylib                  0x0000000101c3c410 _PyEval_EvalFrameDefault + 29072
	163 libpython3.8.dylib                  0x0000000101b534dd function_code_fastcall + 253
	164 libpython3.8.dylib                  0x0000000101c3f662 call_function + 354
	165 libpython3.8.dylib                  0x0000000101c3c410 _PyEval_EvalFrameDefault + 29072
	166 libpython3.8.dylib                  0x0000000101b534dd function_code_fastcall + 253
	167 libpython3.8.dylib                  0x0000000101b52dba PyVectorcall_Call + 122
	168 libpython3.8.dylib                  0x0000000101c3c65b _PyEval_EvalFrameDefault + 29659
	169 libpython3.8.dylib                  0x0000000101c4085e _PyEval_EvalCodeWithName + 3470
	170 libpython3.8.dylib                  0x0000000101b53660 _PyFunction_Vectorcall + 256
	171 libpython3.8.dylib                  0x0000000101c3f662 call_function + 354
	172 libpython3.8.dylib                  0x0000000101c3c4b3 _PyEval_EvalFrameDefault + 29235
	173 libpython3.8.dylib                  0x0000000101c4085e _PyEval_EvalCodeWithName + 3470
	174 libpython3.8.dylib                  0x0000000101b53660 _PyFunction_Vectorcall + 256
	175 libpython3.8.dylib                  0x0000000101c3f662 call_function + 354
	176 libpython3.8.dylib                  0x0000000101c3c373 _PyEval_EvalFrameDefault + 28915
	177 libpython3.8.dylib                  0x0000000101b534dd function_code_fastcall + 253
	178 libpython3.8.dylib                  0x0000000101b56118 method_vectorcall + 168
	179 libpython3.8.dylib                  0x0000000101c3f662 call_function + 354
	180 libpython3.8.dylib                  0x0000000101c3c373 _PyEval_EvalFrameDefault + 28915
	181 libpython3.8.dylib                  0x0000000101c4085e _PyEval_EvalCodeWithName + 3470
	182 libpython3.8.dylib                  0x0000000101b53660 _PyFunction_Vectorcall + 256
	183 libpython3.8.dylib                  0x0000000101b52792 _PyObject_FastCallDict + 146
	184 libpython3.8.dylib                  0x0000000101b540f6 _PyObject_Call_Prepend + 150
	185 libpython3.8.dylib                  0x0000000101bb090b slot_tp_call + 171
	186 libpython3.8.dylib                  0x0000000101b52a16 _PyObject_MakeTpCall + 374
	187 libpython3.8.dylib                  0x0000000101c3f73f call_function + 575
	188 libpython3.8.dylib                  0x0000000101c3c4b3 _PyEval_EvalFrameDefault + 29235
	189 libpython3.8.dylib                  0x0000000101b534dd function_code_fastcall + 253
	190 libpython3.8.dylib                  0x0000000101c3f662 call_function + 354
	191 libpython3.8.dylib                  0x0000000101c3c373 _PyEval_EvalFrameDefault + 28915
	192 libpython3.8.dylib                  0x0000000101c4085e _PyEval_EvalCodeWithName + 3470
	193 libpython3.8.dylib                  0x0000000101c351e0 PyEval_EvalCode + 48
	194 libpython3.8.dylib                  0x0000000101c3234f builtin_exec + 719
	195 libpython3.8.dylib                  0x0000000101b95d71 cfunction_vectorcall_FASTCALL + 177
	196 libpython3.8.dylib                  0x0000000101c3f662 call_function + 354
	197 libpython3.8.dylib                  0x0000000101c3c410 _PyEval_EvalFrameDefault + 29072
	198 libpython3.8.dylib                  0x0000000101c4085e _PyEval_EvalCodeWithName + 3470
	199 libpython3.8.dylib                  0x0000000101b53660 _PyFunction_Vectorcall + 256
	200 libpython3.8.dylib                  0x0000000101c3f662 call_function + 354
	201 libpython3.8.dylib                  0x0000000101c3c410 _PyEval_EvalFrameDefault + 29072
	202 libpython3.8.dylib                  0x0000000101c4085e _PyEval_EvalCodeWithName + 3470
	203 libpython3.8.dylib                  0x0000000101b53660 _PyFunction_Vectorcall + 256
	204 libpython3.8.dylib                  0x0000000101b52dba PyVectorcall_Call + 122
	205 libpython3.8.dylib                  0x0000000101caad44 pymain_run_module + 196
	206 libpython3.8.dylib                  0x0000000101caa176 Py_RunMain + 1414
	207 libpython3.8.dylib                  0x0000000101caabd3 pymain_main + 547
	208 libpython3.8.dylib                  0x0000000101caac59 Py_BytesMain + 57
	209 python3.8                           0x00000001018bff24 start + 52
	210 ???                                 0x0000000000000003 0x0 + 3
)
libc++abi.dylib: terminating with uncaught exception of type NSException
Fatal Python error: Aborted

Current thread 0x000000010fd69dc0 (most recent call first):
  File "/nix/store/2k4cqdc2cjra8zdv949n2501ff6qfzf8-python3.8-matplotlib-3.3.2/lib/python3.8/site-packages/matplotlib/backend_bases.py", line 3499 in new_figure_manager_given_figure
  File "/nix/store/2k4cqdc2cjra8zdv949n2501ff6qfzf8-python3.8-matplotlib-3.3.2/lib/python3.8/site-packages/matplotlib/backend_bases.py", line 3494 in new_figure_manager
  File "/nix/store/2k4cqdc2cjra8zdv949n2501ff6qfzf8-python3.8-matplotlib-3.3.2/lib/python3.8/site-packages/matplotlib/pyplot.py", line 315 in new_figure_manager
  File "/nix/store/2k4cqdc2cjra8zdv949n2501ff6qfzf8-python3.8-matplotlib-3.3.2/lib/python3.8/site-packages/matplotlib/pyplot.py", line 687 in figure
  File "/nix/store/2k4cqdc2cjra8zdv949n2501ff6qfzf8-python3.8-matplotlib-3.3.2/lib/python3.8/site-packages/matplotlib/pyplot.py", line 747 in gcf
  File "/nix/store/2k4cqdc2cjra8zdv949n2501ff6qfzf8-python3.8-matplotlib-3.3.2/lib/python3.8/site-packages/matplotlib/pyplot.py", line 2368 in gca
  File "/nix/store/2k4cqdc2cjra8zdv949n2501ff6qfzf8-python3.8-matplotlib-3.3.2/lib/python3.8/site-packages/matplotlib/pyplot.py", line 2840 in plot
  File "<doctest numdifftools[4]>", line 4 in <module>
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/doctest.py", line 1336 in __run
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/doctest.py", line 1483 in run
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/doctest.py", line 1844 in run
  File "/nix/store/yf5136570n1gi2if7z2i9ac4jy8jbyyr-python3.8-pytest-5.4.3/lib/python3.8/site-packages/_pytest/doctest.py", line 246 in runtest
  File "/nix/store/yf5136570n1gi2if7z2i9ac4jy8jbyyr-python3.8-pytest-5.4.3/lib/python3.8/site-packages/_pytest/runner.py", line 135 in pytest_runtest_call
  File "/nix/store/znanp5yyfw7grp4h9mjrd917clbdmxc6-python3.8-pluggy-0.13.1/lib/python3.8/site-packages/pluggy/callers.py", line 187 in _multicall
  File "/nix/store/znanp5yyfw7grp4h9mjrd917clbdmxc6-python3.8-pluggy-0.13.1/lib/python3.8/site-packages/pluggy/manager.py", line 84 in <lambda>
  File "/nix/store/znanp5yyfw7grp4h9mjrd917clbdmxc6-python3.8-pluggy-0.13.1/lib/python3.8/site-packages/pluggy/manager.py", line 93 in _hookexec
  File "/nix/store/znanp5yyfw7grp4h9mjrd917clbdmxc6-python3.8-pluggy-0.13.1/lib/python3.8/site-packages/pluggy/hooks.py", line 286 in __call__
  File "/nix/store/yf5136570n1gi2if7z2i9ac4jy8jbyyr-python3.8-pytest-5.4.3/lib/python3.8/site-packages/_pytest/runner.py", line 217 in <lambda>
  File "/nix/store/yf5136570n1gi2if7z2i9ac4jy8jbyyr-python3.8-pytest-5.4.3/lib/python3.8/site-packages/_pytest/runner.py", line 244 in from_call
  File "/nix/store/yf5136570n1gi2if7z2i9ac4jy8jbyyr-python3.8-pytest-5.4.3/lib/python3.8/site-packages/_pytest/runner.py", line 216 in call_runtest_hook
  File "/nix/store/yf5136570n1gi2if7z2i9ac4jy8jbyyr-python3.8-pytest-5.4.3/lib/python3.8/site-packages/_pytest/runner.py", line 186 in call_and_report
  File "/nix/store/yf5136570n1gi2if7z2i9ac4jy8jbyyr-python3.8-pytest-5.4.3/lib/python3.8/site-packages/_pytest/runner.py", line 100 in runtestprotocol
  File "/nix/store/yf5136570n1gi2if7z2i9ac4jy8jbyyr-python3.8-pytest-5.4.3/lib/python3.8/site-packages/_pytest/runner.py", line 85 in pytest_runtest_protocol
  File "/nix/store/znanp5yyfw7grp4h9mjrd917clbdmxc6-python3.8-pluggy-0.13.1/lib/python3.8/site-packages/pluggy/callers.py", line 187 in _multicall
  File "/nix/store/znanp5yyfw7grp4h9mjrd917clbdmxc6-python3.8-pluggy-0.13.1/lib/python3.8/site-packages/pluggy/manager.py", line 84 in <lambda>
  File "/nix/store/znanp5yyfw7grp4h9mjrd917clbdmxc6-python3.8-pluggy-0.13.1/lib/python3.8/site-packages/pluggy/manager.py", line 93 in _hookexec
  File "/nix/store/znanp5yyfw7grp4h9mjrd917clbdmxc6-python3.8-pluggy-0.13.1/lib/python3.8/site-packages/pluggy/hooks.py", line 286 in __call__
  File "/nix/store/yf5136570n1gi2if7z2i9ac4jy8jbyyr-python3.8-pytest-5.4.3/lib/python3.8/site-packages/_pytest/main.py", line 272 in pytest_runtestloop
  File "/nix/store/znanp5yyfw7grp4h9mjrd917clbdmxc6-python3.8-pluggy-0.13.1/lib/python3.8/site-packages/pluggy/callers.py", line 187 in _multicall
  File "/nix/store/znanp5yyfw7grp4h9mjrd917clbdmxc6-python3.8-pluggy-0.13.1/lib/python3.8/site-packages/pluggy/manager.py", line 84 in <lambda>
  File "/nix/store/znanp5yyfw7grp4h9mjrd917clbdmxc6-python3.8-pluggy-0.13.1/lib/python3.8/site-packages/pluggy/manager.py", line 93 in _hookexec
  File "/nix/store/znanp5yyfw7grp4h9mjrd917clbdmxc6-python3.8-pluggy-0.13.1/lib/python3.8/site-packages/pluggy/hooks.py", line 286 in __call__
  File "/nix/store/yf5136570n1gi2if7z2i9ac4jy8jbyyr-python3.8-pytest-5.4.3/lib/python3.8/site-packages/_pytest/main.py", line 247 in _main
  File "/nix/store/yf5136570n1gi2if7z2i9ac4jy8jbyyr-python3.8-pytest-5.4.3/lib/python3.8/site-packages/_pytest/main.py", line 191 in wrap_session
  File "/nix/store/yf5136570n1gi2if7z2i9ac4jy8jbyyr-python3.8-pytest-5.4.3/lib/python3.8/site-packages/_pytest/main.py", line 240 in pytest_cmdline_main
  File "/nix/store/znanp5yyfw7grp4h9mjrd917clbdmxc6-python3.8-pluggy-0.13.1/lib/python3.8/site-packages/pluggy/callers.py", line 187 in _multicall
  File "/nix/store/znanp5yyfw7grp4h9mjrd917clbdmxc6-python3.8-pluggy-0.13.1/lib/python3.8/site-packages/pluggy/manager.py", line 84 in <lambda>
  File "/nix/store/znanp5yyfw7grp4h9mjrd917clbdmxc6-python3.8-pluggy-0.13.1/lib/python3.8/site-packages/pluggy/manager.py", line 93 in _hookexec
  File "/nix/store/znanp5yyfw7grp4h9mjrd917clbdmxc6-python3.8-pluggy-0.13.1/lib/python3.8/site-packages/pluggy/hooks.py", line 286 in __call__
  File "/nix/store/yf5136570n1gi2if7z2i9ac4jy8jbyyr-python3.8-pytest-5.4.3/lib/python3.8/site-packages/_pytest/config/__init__.py", line 124 in main
  File "/nix/store/yf5136570n1gi2if7z2i9ac4jy8jbyyr-python3.8-pytest-5.4.3/lib/python3.8/site-packages/pytest/__main__.py", line 7 in <module>
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/runpy.py", line 87 in _run_code
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/runpy.py", line 194 in _run_module_as_main
/nix/store/5y462sc85gni3y2ll1q8pl73hlqjy1ii-pytest-check-hook/nix-support/setup-hook: line 40: 21418 Abort trap: 6           /nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/bin/python3.8 -m pytest
```
