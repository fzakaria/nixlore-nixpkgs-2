From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumiPackages.pulumi-hcloud: init at 1.20.4
Date: Sun, 09 Feb 2025 00:28:44 +0000
Message-ID: <257331.c2645998507@nixpkgs.nixlore.dev>
In-Reply-To: <257331@nixpkgs.nixlore.dev>
References: <257331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257331#issuecomment-2645998507
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This has a merge conflict with the python package, which was updated to 1.21.2, two weeks ago in https://github.com/NixOS/nixpkgs/commit/9645ba516b6f83729a865ecfec89a903fd7720e8 (@mweinelt).

Hm, we can either (1) update pulumi package or (1) revert this particular version bump.

FWIW, **this bump breaks the package**, so I’m in favor of (2) since Pulumi update is not trivial (see #352221).
```
$ git checkout 9645ba516b6f83729a865ecfec89a903fd7720e8
```
```diff
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 355e1219eba3..b53eb229ea5d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11175,7 +11175,7 @@ self: super: with self; {
   };
 
   # If a protobuf upgrade causes many Python packages to fail, please pin it here to the previous version.
-  protobuf = protobuf5;
+  protobuf = protobuf4; # https://github.com/pulumi/pulumi/issues/16828
 
   protobuf3-to-dict = callPackage ../development/python-modules/protobuf3-to-dict { };
```
```
 $ nix build --file . python3Packages.pulumi-hcloud
 error: builder for '/nix/store/3ziqqap5im6pqj12ad8wf49h7cl9rivd-python3.12-pulumi-hcloud-1.21.1.drv' failed with exit code 1;
        last 25 log lines:
        [REDACTED]
        > Running phase: pythonRuntimeDepsCheckHook
        > Executing pythonRuntimeDepsCheck
        > Checking runtime dependencies for pulumi_hcloud-1.0.0a0+dev-py3-none-any.whl
⚠       >   - pulumi<4.0.0,>=3.136.0 not satisfied by version 3.122.0
        For full logs, run 'nix log /nix/store/3ziqqap5im6pqj12ad8wf49h7cl9rivd-python3.12-pulumi-hcloud-1.21.1.drv'.
```
