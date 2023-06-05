From: "isubasinghe" <isubasinghe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to build argo-workflows on aarch64-darwin, falsely complains about missing go.mod file.
Date: Mon, 05 Jun 2023 12:51:02 +0000
Message-ID: <236083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236083
X-GitHub-Login: isubasinghe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
As the title states, it is not possible to build argo-workflows in aarch64 darwin. 
The build works without any issues on x86_64-linux and x86_64-darwin, 
but on aarch64-darwin it falsely(?) complains about a missing go.mod file. I suspect it is a false complaint because I cannot 
reproduce this ( I am filling this bug on behalf of someone in the CNCF slack struggling to get Argo running).  

Likely related to: https://github.com/NixOS/nixpkgs/issues/75926 (at least the code path which leads nix to falsely deduce the problem is a missing go.mod file). 

### Steps To Reproduce
Steps to reproduce the behavior:
1. Clone Argo-Workflows
1.5. Might need to patch the vendorSha256 hash here: https://github.com/argoproj/argo-workflows/blob/master/dev/nix/flake.nix#L163
2. `nix develop ./dev/nix --impure`

### Expected behavior
The build works exactly like on x86_64-darwin. 

### Build log
![image](https://github.com/NixOS/nixpkgs/assets/28187128/9d9734c3-e688-480d-873d-42a6891b60a7)

### Additional context

I am a maintainer for Argo Workflows, I added some fairly basic Nix support for Argo Workflows to make my life a bit easier. 
This has worked great but was untested on aarch64-darwin. Unfortunately someone on the CNCF slack ran into an issue with building Argo Workflows on his machine, which I was unable to reproduce. 

### Notify maintainers
This is me, but unfortunately I do not know what is going on here, nor do I have adequate Nix knowledge to debug it. 

### Metadata

```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.4.0, macOS 13.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.16.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

## Note
Note this hash might need updating when you try it: https://github.com/argoproj/argo-workflows/blob/master/dev/nix/flake.nix#L159
I made a PR here, but this will likely change soon and may need manual updating: https://github.com/argoproj/argo-workflows/pull/11180

---
GitHub: https://github.com/NixOS/nixpkgs/issues/236083
