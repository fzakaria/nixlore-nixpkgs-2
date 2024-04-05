From: "ryota-ka" <ryota-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.dockerTools: missing /tmp
Date: Fri, 05 Apr 2024 07:48:27 +0000
Message-ID: <257172.c2039171878@nixpkgs.nixlore.dev>
In-Reply-To: <257172@nixpkgs.nixlore.dev>
References: <257172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257172#issuecomment-2039171878
X-GitHub-Login: ryota-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil Since 23.11, IIUC, it seems that making the `/tmp` directory is somewhat difficult when you use `dockerTools.{build,stream}LayeredImage`:

- w/ `extraCommands`
  - fails with `mkdir: cannot create directory '/tmp': File exists`
- w/ `fakeRootCommands`, `enableFakechroot = false`
  - `mkdir` itself succeeds but a container from the build image does NOT have `/tmp`
- w/ `fakeRootCommands`, `enableFakechroot = true`
  - fails with `tar: ./dev/shm/lttng-ust-wait-8-0: Cannot open: Permission denied` under a certain condition

I've opened #301755 to fix the problem, but I'm not sure the solution is appropriate as I'm not very familiar with the way we build a Docker image with Nix.
I would appreciate it if you could review it.
