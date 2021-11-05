From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/test-driver: It's to difficult to get dedicated windows for each VM under test
Date: Fri, 05 Nov 2021 12:46:06 +0000
Message-ID: <144742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144742
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The `nixos/tests/make-test-python.nix` file contains a function to write NixOS tests, as described in the manual.

This function returns an attribute set with both a `driver` and a `driverInteractive` attribute.

You can use both attributes to start an interactive test session with

```
./result/bin/nixos-test-driver --interactive
```
The main difference between those attributes is that `driver` uses the `qemu_test` package while `driverInteractive` uses the `qemu` package, which adds a few optional features which make it possible to launch a dedicated window for each VM by setting the `QEMU_OPTS` environment variable to `-display gtk` before starting the test driver. (At least when using flakes and the build sandbox this environment variable is required, but I don't know for sure how that behaves when using `nix-build` or without the build sandbox). There is some code that conditionally sets a `-nographics` option, which I assume will always be set when that derivation is built inside the sandbox:
https://github.com/NixOS/nixpkgs/blob/2ba07329882495ba2f9ca3def8b1c3d2d33c4e37/nixos/lib/test-driver/test-driver.py#L247

So to get a good interactive experience, a user has to
* use the  `driverInteractive` attribute
* pass the `--interactive` flag and
* set the `QEMU_OPTS` environment variable to `-display gtk`

And not performing the first or the third step leads to a bad command-line only interactive experience (it's bad because it lacks proper shell access to individual systems under test).

I would like it if we could fix this so that its easier for users to find their way to the good interactive experience.

The ideas that I have for now would be
* determining at runtime which display options to pass to QEMU and
* emitting a warning in the interactive test driver shell if
  * required UI libs are missing because it is launched from the `driver` attribute or
  * no display is detected so that the automatic display options won't work
* Getting rid of the `driverInteractive` attribute. (I think it exists as a separate thing to keep the closure size of tests small. I wonder if that could also be achieved by having the `driver` attribute produce 2 outputs. The default uses `qemu` while a secondary one uses `qemu_test` and is depended on by the actual tests.)

### Steps To Reproduce
Steps to reproduce the behavior:
1. ...
2. ...
3. ...

### Expected behavior
IMO `./result/bin/nixos-test-driver --interactive` should launch a dedicated window for each VM or emit some kind of warning.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
For historical context, until recently both attributes used to contain separate files for interactively and non-interactive launches.

Before #125979 both `driverInteractive` and `driver` used to contain the following files:
```
> tree result/
result/
├── bin
│   ├── nixos-run-vms
│   └── nixos-test-driver
└── test-script
```
with `./result/bin/nixos-test-driver` starting an interactive session on the command line and `./result/bin/nixos-run-vms` starting a full run with the test script.

After  #125979 they both contain the following files:
```
> tree result/
result/
├── bin
│   └── nixos-test-driver
└── test-script
```
with `./result/bin/nixos-test-driver --interactive` starting an interactive session on the command line and `./result/bin/nixos-test-driver` starting a full run with the test script.

I was a bit confused by the missing file and the change in the meaning of of running `./result/bin/nixos-test-driver`, but that's documented and I think it's fine and intentional.
### Notify maintainers
@Ma27 @andir @blaggacao 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.12, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5pre20211007_844dd90`
 - channels(mschwaig): `""`
 - channels(root): `"nixos-21.03pre262020.f211631c1cb, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: test-driver
# a list of nixos modules affected by the problem
module: test-driver
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144742
