From: "StephenWithPH" <StephenWithPH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman machine VM fails to start on MacOS due to gvproxy runtime path resolution
Date: Mon, 11 Oct 2021 20:52:37 +0000
Message-ID: <141041.c940432249@nixpkgs.nixlore.dev>
In-Reply-To: <141041@nixpkgs.nixlore.dev>
References: <141041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141041#issuecomment-940432249
X-GitHub-Login: StephenWithPH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can't do anything to fix this here, would need to happen upstream.

Upstream had considered (in https://github.com/containers/podman/pull/11449#issuecomment-916257054) making this build-time configurable. I believe that would have worked quite well for nix. Sadly (for us), they went with runtime.

> store paths get written to the vm config and break when GCed

Am I correct to understand that you're referring to what ends up in `$HOME/.config/containers/podman/machine/qemu/<VM NAME HERE>.json`:
```json
{
  "CPUs": 2,
  "CmdLine": [
    "/nix/store/hbz1lflkjc4kjjbx2gp5kh0dmii1f5n8-qemu-6.1.0/bin/qemu-system-x86_64",
    "-m"
```
If so, it seems that `containers.conf` is really the challenge for nix-ifying podman. I stumbled upon https://github.com/containers/common/issues/346, which seems very close to the same set of problems.

I'm going to drop some links among the relevant issues; perhaps there's a way to handle this upstream.
