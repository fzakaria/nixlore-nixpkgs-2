From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden: build from source
Date: Tue, 31 Jan 2023 10:35:35 +0000
Message-ID: <212712.c1410122168@nixpkgs.nixlore.dev>
In-Reply-To: <212712@nixpkgs.nixlore.dev>
References: <212712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212712#issuecomment-1410122168
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bitwarden-bin` works well but `bitwarden` failed to build.

![image](https://user-images.githubusercontent.com/11229748/215736717-b8283dc0-3df2-42b8-b97a-088b19079819.png)

```console
$ nix run github:nixos/nixpkgs/pull/212712/head#bitwarden
error: builder for '/nix/store/s8niinrdv5q85fhsbhrvfdwqzsgkn92v-bitwarden-desktop-2023.1.1-npm-deps.drv' failed with exit code 127;
       last 7 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/bkbnk2y7jzzixgqgyn2p3y7mpllcjkvh-source
       > source root is source
       > patching sources
       > /nix/store/vcin1kwfmn4izsm8lcn6706qygf6cqdk-stdenv-linux/setup: line 112: jq: command not found
       > /nix/store/vcin1kwfmn4izsm8lcn6706qygf6cqdk-stdenv-linux/setup: line 112: sponge: command not found
       > /nix/store/vcin1kwfmn4izsm8lcn6706qygf6cqdk-stdenv-linux/setup: line 129: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/s8niinrdv5q85fhsbhrvfdwqzsgkn92v-bitwarden-desktop-2023.1.1-npm-deps.drv'.
error: 1 dependencies of derivation '/nix/store/hsprymna30djpjnr6qy7f5lcwb9p1c72-bitwarden-desktop-2023.1.1.drv' failed to build
```

```console
$ nix log /nix/store/s8niinrdv5q85fhsbhrvfdwqzsgkn92v-bitwarden-desktop-2023.1.1-npm-deps.drv
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/bkbnk2y7jzzixgqgyn2p3y7mpllcjkvh-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
/nix/store/vcin1kwfmn4izsm8lcn6706qygf6cqdk-stdenv-linux/setup: line 112: jq: command not found
/nix/store/vcin1kwfmn4izsm8lcn6706qygf6cqdk-stdenv-linux/setup: line 112: sponge: command not found
/nix/store/vcin1kwfmn4izsm8lcn6706qygf6cqdk-stdenv-linux/setup: line 129: pop_var_context: head of shell_variables not a function context
```
