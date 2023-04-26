From: "JonBoyleCoding" <JonBoyleCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Conan 2.0 (`nixos-unstable`)
Date: Wed, 26 Apr 2023 17:46:54 +0000
Message-ID: <228361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228361
X-GitHub-Login: JonBoyleCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Use the following `flake.nix` to create a shell with `conan`
```nix
{
	inputs = {
		nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
		flake-utils.url = "github:numtide/flake-utils";
	};

	outputs = { self, nixpkgs, flake-utils }:
		flake-utils.lib.eachDefaultSystem (system:
		let
			pkgs = import nixpkgs { inherit system; };

			build_libs = with pkgs; [
				conan
			];
		in
		{

			devShells.default = pkgs.mkShell {
				packages = build_libs;
			};
		});
}
```
The `flake.lock` revision for nixpkgs is c8018361fa1d1650ee8d4b96294783cf564e8a7f

### Build log

https://gist.github.com/JonBoyleCoding/5e8361d3af042b508cdbd286fc3e5185
```console
       > =========================== short test summary info ============================
       > FAILED conans/test/integration/command_v2/list_test.py::TestListPrefs::test_list_pkg_ids[True] - AssertionError: assert 'default\n  z...os: Windows\n' == 'default\n  z...  ...
       > FAILED conans/test/integration/command_v2/list_test.py::TestListPrefs::test_list_pkg_ids_all_rrevs[True] - AssertionError: assert 'default\n  z...os: Windows\n' == 'default\n  z...  ...
       > FAILED conans/test/integration/command_v2/list_test.py::TestListPrefs::test_list_latest_prevs[True] - AssertionError: assert 'default\n  z...os: Windows\n' == 'default\n  z...  ...
       > FAILED conans/test/integration/command_v2/list_test.py::TestListPrefs::test_list_all_prevs[True] - AssertionError: assert 'default\n  z...os: Windows\n' == 'default\n  z...  ...
```
### Notify maintainers

@HaoZeke

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.108, NixOS, 22.11 (Raccoon), 22.11.3889.f5364316e31`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11"`
 - channels(jonathan): `"home-manager-22.11.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228361
