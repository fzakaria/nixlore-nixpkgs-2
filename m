From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodePackages: regenerate with node2nix 1.9.0
Date: Mon, 25 Jan 2021 09:44:10 +0000
Message-ID: <110545.c766689376@nixpkgs.nixlore.dev>
In-Reply-To: <110545@nixpkgs.nixlore.dev>
References: <110545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110545#issuecomment-766689376
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` now fails on master (so will now fail everywhere AFAICS?):

```
HEAD is now at 40f27ff2bef Merge pull request #110545 from svanderburg/node2nix-update
$ nix-env -f /home/aengelen/.cache/nixpkgs-review/rev-f217c0ea7c148ddc0103347051555c7c252dcafb/nixpkgs -qaP --xml --out-path --show-trace
error: stack overflow (possible infinite recursion)
```

Might be related to the zigbee2mqtt change in this PR, we saw something similar in #110394 .
