From: "stratdev3" <stratdev3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docker running sh command inside a podman container do not return to prompt
Date: Thu, 17 Nov 2022 13:25:35 +0000
Message-ID: <201630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201630
X-GitHub-Login: stratdev3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

In a podman container, running another container using `docker run -c` argument do not return to prompt

### Steps To Reproduce

Just run into a podman container as simple user

```console 
[user@system:~]$ systemctl --user start podman.socket
[user@system:~]$ podman run -it --rm --name test -v $XDG_RUNTIME_DIR/podman/podman.sock:/var/run/docker.sock docker.io/docker
```
So, we're in the container and running command with `-c` arg using docker

```console 
/ # docker run --rm node sh -c "echo hello"
hello
```

The command never end and do not return to the current prompt

### Expected behavior

running the `sh -c` arg should return to prompt after command is ended

```console 
/ # docker run --rm node sh -c "echo hello"
hello
/ # 
```

### Metadata

 ```console 
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m" 
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.78, NixOS, 22.05 (Quokka), 22.05.4243.814f8f3363c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201630
