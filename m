From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: fix a display-manager race condition
Date: Mon, 09 Aug 2021 01:09:44 +0000
Message-ID: <133204.c894893566@nixpkgs.nixlore.dev>
In-Reply-To: <133204@nixpkgs.nixlore.dev>
References: <133204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133204#issuecomment-894893566
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

checked a couple of display manager packages on arch and they have

sddm
```
Conflicts=getty@tty1.service
After=systemd-user-sessions.service getty@tty1.service plymouth-quit.service systemd-logind.service
```

lightdm
```
Conflicts=getty@tty1.service
After=getty@tty1.service systemd-user-sessions.service plymouth-quit.service acpid.service
```

so only the after should be needed

could you try just adding `systemd-user-sessions.service`?
