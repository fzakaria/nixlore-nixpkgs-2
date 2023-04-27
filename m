From: "FavoritoHJS" <FavoritoHJS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hwmixvolume in alsa-tools doesn't work.
Date: Thu, 27 Apr 2023 21:37:45 +0000
Message-ID: <228601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228601
X-GitHub-Login: FavoritoHJS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Trying to run `hwmixvolume` results in import failures.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install the `alsa-tools` package
2. Try to run hwmixvolume
3. ...
4. `ModuleNotFoundError: No module named 'gi'`

### Expected behavior
hwmixvolume to start and show a window.

### Additional context
Seems like 2 dependencies are missing:
- `gi` in `pygobject3`: Already packaged, just needs to be added to dependencies.
- `pyalsa`: Not packaged... I might have cobbled together something that works, though. Probably horrible quality. And yes, those are tabs, sorry.
```nix
# Based on "17.27.1.2.1. Python library packages in Nixpkgs" from the nixpkgs manual.
buildPythonPackage rec{
	pname = "pyalsa";
	version = "1.2.7";
	src = fetchTarball {
		#TODO: Automagically determine correct URL based on pname and version.
		url = "http://www.alsa-project.org/files/pub/pyalsa/pyalsa-1.2.7.tar.bz2";
		sha256 = "03bqg9x3xnwcj4dvb1djfy5vbpcxam7f2f8x70hy743xr4hryslg";
	};
	buildInputs = [
		alsa-lib
	];
	doCheck = false;
	meta = {
		homepage = "https://www.alsa-project.org/";
		description = "Python binding for the ALSA library. CUSTOM WRAPPER";
	};
}
```
### Notify maintainers
@AndersonTorres @fps

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.104, NixOS, 22.11 (Raccoon), 22.11.3339.da26ae9f6ce`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228601
