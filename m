From: "lriesebos" <lriesebos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman rootless startup: missing dependency in systemd PATH
Date: Fri, 30 Dec 2022 19:42:05 +0000
Message-ID: <138423.c1368067879@nixpkgs.nixlore.dev>
In-Reply-To: <138423@nixpkgs.nixlore.dev>
References: <138423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138423#issuecomment-1368067879
X-GitHub-Login: lriesebos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same issue here in a nix shell. `podman` is basically useless in its current form (nixpkgs 22.11, but unstable seems to be unchanged).
```
$ cat shell.nix 
{ pkgs ? import <nixpkgs> { } }:

pkgs.mkShell {
  buildInputs = with pkgs; [ shadow podman ];
}
$ nix-shell --pure

[nix-shell:~]$ podman run -it alpine:latest
ERRO[0000] running `/nix/store/50vlvr7ic48qjlb2haylsvzld76lva3a-shadow-4.11.1/bin/newuidmap 24222 0 1000 1 1 100000 65536`: newuidmap: write to uid_map failed: Operation not permitted 
Error: cannot set up namespace using "/nix/store/50vlvr7ic48qjlb2haylsvzld76lva3a-shadow-4.11.1/bin/newuidmap": should have setuid or have filecaps setuid: exit status 1
```
also open to suggestions

edit: error was produced on Ubuntu 20.04, seems to work fine for Fedora 37
