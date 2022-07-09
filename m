From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sshd Always Killed in Initrd
Date: Sat, 09 Jul 2022 06:04:09 +0000
Message-ID: <180776.c1179486598@nixpkgs.nixlore.dev>
In-Reply-To: <180776@nixpkgs.nixlore.dev>
References: <180776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180776#issuecomment-1179486598
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Expected behavior:
Log into initrd sshd and remain logged in throughout boot and startup of system.

Actual behavior:
Log into sshd and become disconnected when Stage 2 boot begins.

I'm able to temporarily pause Stage 1 boot and log into sshd with this code:

```
boot.initrd.postDeviceCommands = 
  ''
    sleep 60 && echo 1 > /tmp/continue &
    echo 'waiting for ssh login...'
    mkfifo /tmp/continue
    cat /tmp/continue
  '';
```
