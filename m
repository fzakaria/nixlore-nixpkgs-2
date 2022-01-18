From: "kirinnee" <kirinnee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: JetBrains `remote-dev-server`
Date: Tue, 18 Jan 2022 16:36:31 +0000
Message-ID: <153335.c1015590704@nixpkgs.nixlore.dev>
In-Reply-To: <153335@nixpkgs.nixlore.dev>
References: <153335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153335#issuecomment-1015590704
X-GitHub-Login: kirinnee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After much investigation, the bash scripts process goes likes this:
`remote-dev-sever.sh` calls `launcher.sh` which calls `<ide>.sh` which launches a Java process headless with new configurations.

The culprit is mainly within the `launcher.sh` file.

`launcher.sh` navigates manually relative to the binary (`idea-ultimate` or `goland`, whichever the case is) to locate the JBR (which is JetBrain's JRE/JDK fork) and creates a symbolic link the your home folder under `~/.cache/Jetbrains/RemoteDev-<IDE>` as something they term as `JBR` (JetBrain Runtime, I assume). It then uses this symlink-ed path as an environment variable to launch the IDE headlessly.

Now we have 2 different problems:
1. Idea Ultimate has no JBR bundled (it's as @lorenzleutgeb quoted, the `-no-jbr-` URL). The symlink will fail and the scripts will not run.

2. Goland (and CLion and others) DO have JBR (in the nix packages). However, the in the `~/.cache/JetBrains/RemoteDev-<IDE>/` has JBR (among other things) symbolically linked to `/nix/store`  (multiple times, once for each project) and this will require `sudo` execution to move or delete (which are part of the `launcher.sh` files).

We all know `sudo` does not play well with `nix`, hence if we run `sudo`, we will lose all the `$PATH` info and enter the IDE as `root`. I have tried `sudo -E` and moving environment variables in various combinations, but none of them works (client refuses to connect). Only naked `sudo` works.

Here are the configurations I tested (assume non-root user is `mc`, and omitted `$(dirname $(which goland))/../goland-2021.3.2/bin` for brevity ):

| Command | Can connect | Have `nix-shell` environment | Problem |
| ----------- | ----------- | ------------------------- | -------------------|
|  `nix-shell -p jetbrains.goland`  + `remote-dev-server.sh run .` | ❌  | ❌  | No permission |
|  `nix-shell -p jetbrains.goland`  + `sudo remote-dev-server.sh run .`  | ✅ | ❌  | No `nix-shell` environment, `root` user |
|  `nix-shell -p jetbrains.goland`  + `sudo -E remote-dev-server.sh run .`  | ❌  |  ❓   | Process runs, but cannot connect |
 |  `nix-shell -p jetbrains.goland`  + `sudo -E env USER=root HOME=/root remote-dev-server.sh run .`  | ✅  |  ❌    | No `nix-shell` environment, `root` user |
 |  `nix-shell -p jetbrains.goland`  + `sudo env PATH=$PATH remote-dev-server.sh run .`  | ✅  |  ❌    | No `nix-shell` environment, `root` user |
 |  `nix-shell -p jetbrains.goland`  + `sudo -u mc remote-dev-server.sh run .`  | ❌  |  ❓     | No permission |
 |  `nix-shell -p jetbrains.goland`  + `sudo remote-dev-server.sh run .` with `/etc/sudoers` disable `reset_env` and removed `secure_path`  | ✅   |  ❌      | No `nix-shell` environment, `root` user |
  |  `sudo -E USER=mc nix-shell -p jetbrains.goland`  + `remote-dev-server.sh run .`  | ✅   |  ❌      | No `nix-shell` environment, `root` user |
|  `sudo -E USER=mc nix-shell -p jetbrains.goland`  + `USER=root remote-dev-server.sh run .`  | ✅   |  ❌      | No `nix-shell` environment, `root` user |

and a bunch of other combinations I cannot remember. Fundamentally, I don't know/understand how `launcher.sh` affects the IDE, which makes this very hard.

Please let me know what can I try to get this work, thank you!
