From: "exFalso" <exFalso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docker: version 20.10.2, using --host=fd:// gives socket error
Date: Mon, 01 Feb 2021 15:39:10 +0000
Message-ID: <111578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111578
X-GitHub-Login: exFalso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Apparently this bug was already caught in the original PR https://github.com/NixOS/nixpkgs/pull/108960, but for some reason the fix got later reverted in https://github.com/NixOS/nixpkgs/pull/109447? 

The error message from systemd is:
```
Feb 01 16:20:16 asd dockerd[21349]: time="2021-02-01T16:20:16.197031255+01:00" level=info msg="Starting up"
Feb 01 16:20:16 asd dockerd[21349]: failed to load listeners: no sockets found via socket activation: make sure the service was started by systemd
Feb 01 16:20:16 asd systemd[1]: docker.service: Main process exited, code=exited, status=1/FAILURE
```

**To Reproduce**

```
  virtualisation.docker.enable = true;
```

**Expected behavior**

docker should start

**Additional context**

`--host=unix://` fixes it

**Notify maintainers**

@mikroskeem @roberth 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.91, NixOS, 21.03pre265130.f217c0ea7c1 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(exfalso): `"nixos-21.03pre265130.f217c0ea7c1"`
 - channels(root): `"nixos-21.03pre265130.f217c0ea7c1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111578
