From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Appimage-run: Browser redirect for login not working
Date: Tue, 21 May 2024 18:41:25 +0000
Message-ID: <256864.c2123229608@nixpkgs.nixlore.dev>
In-Reply-To: <256864@nixpkgs.nixlore.dev>
References: <256864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256864#issuecomment-2123229608
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is one more issue though. When try to install `isaac-sim` from the launcher, I got the following error in the log:

```
11:36:14.634 › [01a53fb4-2c0f-466f-976a-1b8f5c62af49] Extracting isaac_sim@2023.1.1 to /home/breakds/.local/share/ov/pkg/isaac_sim-2023.1.1...
11:36:14.640 › (node:24675) [DEP0005] DeprecationWarning: Buffer() is deprecated due to security and usability issues. Please use the Buffer.alloc(), Buffer.allocUnsafe(), or Buffer.from() methods instead.
(Use `omniverse-launcher --trace-deprecation ...` to show where the warning was created)
11:38:38.655 › [01a53fb4-2c0f-466f-976a-1b8f5c62af49] Load installation scripts from /home/breakds/.local/share/ov/pkg/isaac_sim-2023.1.1
11:38:38.896 › [01a53fb4-2c0f-466f-976a-1b8f5c62af49] Post-install /home/breakds/.local/share/ov/pkg/isaac_sim-2023.1.1/omni.isaac.sim.post.install.sh
11:38:38.896 › Running "/home/breakds/.local/share/ov/pkg/isaac_sim-2023.1.1/omni.isaac.sim.post.install.sh"
11:38:38.923 › Dequeue [01a53fb4-2c0f-466f-976a-1b8f5c62af49] isaac_sim.
11:38:38.924 › Reset current installer.
11:38:38.924 › [01a53fb4-2c0f-466f-976a-1b8f5c62af49] Removing the artifact path /home/breakds/.local/share/ov/pkg/isaac_sim-2023.1.1/Isaac Sim.zip due to an error.
11:38:40.050 › [01a53fb4-2c0f-466f-976a-1b8f5c62af49] Removing the installation path /home/breakds/.local/share/ov/pkg/isaac_sim-2023.1.1 due to an error.
11:38:41.853 › Error: Isaac Sim Post-Installation Script
Creating extension_examples symlink...
~/.local/share/ov/pkg/isaac_sim-2023.1.1 ~
~
```

And the installation is going to fail. I suspect we will need to patch isaac sim's installation script, but it gets deleted after the failure of installation.
