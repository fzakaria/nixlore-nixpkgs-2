From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python applications propagate python and messes up PATH
Date: Fri, 29 Apr 2022 10:01:58 +0000
Message-ID: <170887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170887
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I have the equivalent of
```
stdenv.mkShell {
  buildInputs = with pkgs; [
		myPythonEnvWithSomeLibraries  # my python.withPackages with 2/3 libraries
        yq  # a python application
	];
}
```
I start my shell with nix develop / nix-shell. Then when I run python I get a basic python != myPythonEnvWithSomeLibraries. I investigated a bit and turns out that `yq` is a python application and it has python in its propagatedBuildInputs.
When I enter my nix-shell yq's propagated python ends up at the beginning of my PATH, thus shadowing myPythonEnvWithSomeLibraries's interpreter.

I have 2 questions then:
- I think Python applications shouldn't propagate python ? python packaging is so complex that I wonder if I miss something. Sorry if I missed a closed ticket (found https://github.com/NixOS/nixpkgs/issues/10597 that could be related)
- to work around it, how could I remove python from the propagatedBuildInputs of yq ?

### Expected behavior
Python applications should not shadow my shell python interpreter.

### Notify maintainers

cc @FRidh

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.34, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170887
