From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doctest: 2.4.9 -> 2.4.11
Date: Fri, 26 May 2023 15:44:40 +0000
Message-ID: <233741.c1564586924@nixpkgs.nixlore.dev>
In-Reply-To: <233741@nixpkgs.nixlore.dev>
References: <233741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233741#issuecomment-1564586924
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like a non-determinism in paperwork. Building on my local machine with `nix-build -A paperwork --check` I get an error  that the paperwork derivation might not be deterministic

Last lines of the log-file, building in  master branch
```
$ nix-build -A paperwork --check
[...]
dbus-daemon[1534]: [session uid=1000 pid=1534] Activating service name='org.a11y.Bus' requested by ':1.0' (uid=1000 pid=1535 comm="/nix/store/95cxzy2hpizr23343b8bskl4yacf4b3l-python" label="kernel")
dbus-daemon[1534]: [session uid=1000 pid=1534] Successfully activated service 'org.a11y.Bus'

(paperwork-gtk:1535): dbind-WARNING **: 15:38:50.556: AT-SPI: Error retrieving accessibility bus address: org.a11y.Bus.Error: Failed to spawn child process “/run/current-system/sw/bin/dbus-daemon” (No such file or directory)
[WARNING] [paperwork_backend.index.whoosh] Failed to open index 'file:///build/tmp.420JDWMjeU/.local/share/paperwork2/workdir_data/papers_ABUnWkwm/index': Index 'MAIN' does not exist in FileStorage('/build/tmp.420JDWMjeU/.local/share/paperwork2/workdir_data/papers_ABUnWkwm/index'). Will rebuild index from scratch
Detected system:   
[WARNING] [openpaperwork_core.cmd.chkdeps] WARNING: Unknown distribution. Can't suggest packages to install
Missing dependencies:
- libreoffice (package: UNKNOWN)
Don't know how to install missing dependencies. Sorry.
Failed to launch bus: Failed to spawn child process ?/run/current-system/sw/bin/dbus-daemon? (No such file or directory)test_position_center (widget.tests_flowlayout.TestPositioning) ... ok
test_position_center_spacing (widget.tests_flowlayout.TestPositioning) ... ok
test_position_center_spacing_tight (widget.tests_flowlayout.TestPositioning) ... ok
test_position_end (widget.tests_flowlayout.TestPositioning) ... ok
test_position_start (widget.tests_flowlayout.TestPositioning) ... ok
test_position_startend (widget.tests_flowlayout.TestPositioning) ... ok
test_position_startend_spacing (widget.tests_flowlayout.TestPositioning) ... ok

----------------------------------------------------------------------
Ran 7 tests in 0.000s

OK
pythonCatchConflictsPhase
pythonRemoveBinBytecodePhase
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
error: derivation '/nix/store/pjrmjfps0apf9jar29z0npdpkmik7z9c-paperwork-2.1.2.drv' may not be deterministic: output '/nix/store/gcdgy4nlz3xyas6i58g77l25135c88vz-paperwork-2.1.2' differs
```

... and in this doctest update from this pull request

```
$ nix-build -A paperwork --check
[...]
dbus-daemon[1534]: [session uid=1000 pid=1534] Activating service name='org.a11y.Bus' requested by ':1.0' (uid=1000 pid=1535 comm="/nix/store/95cxzy2hpizr23343b8bskl4yacf4b3l-python" label="kernel")
dbus-daemon[1534]: [session uid=1000 pid=1534] Successfully activated service 'org.a11y.Bus'

(paperwork-gtk:1535): dbind-WARNING **: 15:33:52.059: AT-SPI: Error retrieving accessibility bus address: org.a11y.Bus.Error: Failed to spawn child process “/run/current-system/sw/bin/dbus-daemon” (No such file or directory)
[WARNING] [paperwork_backend.index.whoosh] Failed to open index 'file:///build/tmp.s4qdInzpMh/.local/share/paperwork2/workdir_data/papers_vb1cOoW2/index': Index 'MAIN' does not exist in FileStorage('/build/tmp.s4qdInzpMh/.local/share/paperwork2/workdir_data/papers_vb1cOoW2/index'). Will rebuild index from scratch
Detected system:   
[WARNING] [openpaperwork_core.cmd.chkdeps] WARNING: Unknown distribution. Can't suggest packages to install
Missing dependencies:
- libreoffice (package: UNKNOWN)
Don't know how to install missing dependencies. Sorry.
Failed to launch bus: Failed to spawn child process ?/run/current-system/sw/bin/dbus-daemon? (No such file or directory)test_position_center (widget.tests_flowlayout.TestPositioning) ... ok
test_position_center_spacing (widget.tests_flowlayout.TestPositioning) ... ok
test_position_center_spacing_tight (widget.tests_flowlayout.TestPositioning) ... ok
test_position_end (widget.tests_flowlayout.TestPositioning) ... ok
test_position_start (widget.tests_flowlayout.TestPositioning) ... ok
test_position_startend (widget.tests_flowlayout.TestPositioning) ... ok
test_position_startend_spacing (widget.tests_flowlayout.TestPositioning) ... ok

----------------------------------------------------------------------
Ran 7 tests in 0.000s

OK
pythonCatchConflictsPhase
pythonRemoveBinBytecodePhase
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
error: derivation '/nix/store/2d6xpylsiyf0v5fa02slwa6dvapywdi1-paperwork-2.1.2.drv' may not be deterministic: output '/nix/store/2jvw5vv5ddpw40lkg5yg33wz15p50ypn-paperwork-2.1.2' differs
```
it does looks a pretty complicated set of Python packages, in which a lot of things happen during build that might not be reproducible, e.g. tests attempt to use dbus or doing virtual screenshots.

Anyway, I _think_ this might just be a red herring, as it already is flaky in the master branch.
