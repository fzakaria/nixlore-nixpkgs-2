From: "m1keil" <m1keil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot install `cve-bin-tool` derivation on macOS
Date: Thu, 30 Mar 2023 02:55:45 +0000
Message-ID: <223845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223845
X-GitHub-Login: m1keil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Trying to install (either with nix-env or nix-shell) `cve-bin-tool` fails.
I'm not sure if this is a macOS only issue or not.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-env -iA nixpkgs.cve-bin-tool`
2. Wait for install to fail with error:
```console
ERROR: Could not find a version that satisfies the requirement packaging<22.0 (from cve-bin-tool) (from versions: none)
ERROR: No matching distribution found for packaging<22.0
```
### Additional context
Relevant error logs:
```console
$ nix-env -iA nixpkgs.cve-bin-tool
installing 'cve-bin-tool-3.1.2'
this derivation will be built:
  /nix/store/y8xnbkpr31hw536kvk2yqllcp9lxm08z-cve-bin-tool-3.1.2.drv
building '/nix/store/y8xnbkpr31hw536kvk2yqllcp9lxm08z-cve-bin-tool-3.1.2.drv'...

<redacted>

removing build/bdist.macosx-11.0-arm64/wheel
Finished executing setuptoolsBuildPhase
installing
Executing pipInstallPhase
/private/tmp/nix-build-cve-bin-tool-3.1.2.drv-0/source/dist /private/tmp/nix-build-cve-bin-tool-3.1.2.drv-0/source
Processing ./cve_bin_tool-3.1.2-py3-none-any.whl
Requirement already satisfied: jsonschema>=3.0.2 in /nix/store/6gg63b2dq5my3pki913nadsh7c23f4yk-python3.10-jsonschema-4.17.3/lib/python3.10/site-packages (from cve-bin-tool==3.1.2) (4.17.3)
Requirement already satisfied: plotly in /nix/store/hizq049d0i7nchd3g2d645c54wng39vg-python3.10-plotly-5.13.1/lib/python3.10/site-packages (from cve-bin-tool==3.1.2) (5.13.1)
ERROR: Could not find a version that satisfies the requirement packaging<22.0 (from cve-bin-tool) (from versions: none)
ERROR: No matching distribution found for packaging<22.0

error: builder for '/nix/store/y8xnbkpr31hw536kvk2yqllcp9lxm08z-cve-bin-tool-3.1.2.drv' failed with exit code 1;
       last 10 log lines:
       > Finished executing setuptoolsBuildPhase
       > installing
       > Executing pipInstallPhase
       > /private/tmp/nix-build-cve-bin-tool-3.1.2.drv-0/source/dist /private/tmp/nix-build-cve-bin-tool-3.1.2.drv-0/source
       > Processing ./cve_bin_tool-3.1.2-py3-none-any.whl
       > Requirement already satisfied: jsonschema>=3.0.2 in /nix/store/6gg63b2dq5my3pki913nadsh7c23f4yk-python3.10-jsonschema-4.17.3/lib/python3.10/site-packages (from cve-bin-tool==3.1.2) (4.17.3)
       > Requirement already satisfied: plotly in /nix/store/hizq049d0i7nchd3g2d645c54wng39vg-python3.10-plotly-5.13.1/lib/python3.10/site-packages (from cve-bin-tool==3.1.2) (5.13.1)
       > ERROR: Could not find a version that satisfies the requirement packaging<22.0 (from cve-bin-tool) (from versions: none)
       > ERROR: No matching distribution found for packaging<22.0
       >
       For full logs, run 'nix log /nix/store/y8xnbkpr31hw536kvk2yqllcp9lxm08z-cve-bin-tool-3.1.2.drv'.
```
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.3.0, macOS 13.2.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.3`
 - channels(michael): `""`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223845
