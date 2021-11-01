From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 3.9.0 -> 3.12.0
Date: Mon, 01 Nov 2021 04:36:31 +0000
Message-ID: <143930.c955923160@nixpkgs.nixlore.dev>
In-Reply-To: <143930@nixpkgs.nixlore.dev>
References: <143930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143930#issuecomment-955923160
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason it seems to ignore `"terminal.integrated.shell.linux"` and I have to explicitly override the zsh profile.

For all I know though this is due to local state preferring some "zsh" profile that was previously in-use.

Not sure that this is a fault of the PR or a reason to block, seeing as the workaround wasn't hard to guess/discover and works fine.

```
    // no longer has effect?
    "terminal.integrated.shell.linux": "/run/current-system/sw/bin/zsh",
    "terminal.integrated.profiles.linux": {
        // "bash": {
        //     "path": "bash",
        //     "icon": "terminal-bash"
        // },
        "zsh": {
            "path": "/run/current-system/sw/bin/zsh"
        },
        // "fish": {
        //     "path": "fish"
        // },
        // "tmux": {
        //     "path": "tmux",
        //     "icon": "terminal-tmux"
        // },
        // "pwsh": {
        //     "path": "pwsh",
        //     "icon": "terminal-powershell"
        // }
    },
```
