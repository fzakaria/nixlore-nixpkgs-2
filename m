From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker running sh command inside a podman container do not return to prompt
Date: Fri, 18 Nov 2022 14:01:27 +0000
Message-ID: <201630.c1320031678@nixpkgs.nixlore.dev>
In-Reply-To: <201630@nixpkgs.nixlore.dev>
References: <201630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201630#issuecomment-1320031678
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello

1. any kind of mismatch between podman's docker compat socket and docker behavior should be directed to the podman team, this isn't related to NixOS
2. This is exactly how docker behaves
  * You're not using `-it` to retain an interactive tty
  * Even if you add that your process is dead. If in `zsh` you run `sh -c "echo hello"` you won't stay in `sh` you drop back into `zsh` because the process is done
  
Also you shouldn't have to systemctl start anything if you're configuring podman via nixos config
