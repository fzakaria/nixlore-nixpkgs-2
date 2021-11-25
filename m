From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39: backport patch to accomodate system library changes in Big Sur
Date: Thu, 25 Nov 2021 00:05:09 +0000
Message-ID: <146477.c978511836@nixpkgs.nixlore.dev>
In-Reply-To: <146477@nixpkgs.nixlore.dev>
References: <146477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146477#issuecomment-978511836
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding nix-copy-closure; is there a way to use other ssh-ports than 22? I couldn't get this to work. I tried editing `~/.ssh/config` without luck:
```
Host catalina
	HostName 192.168.0.41
	Port 2222
	User tobias
```

And doing
```sh
$ nix-copy-closure --from catalina /nix/store/ysjpxinb0fhd9nl96z12r59sz1wpy8b0-python3-3.9.6
zsh:1: command not found: nix-store
error: cannot connect to 'catalina'
```

Doing `ssh catalina` worked just fine, but nix-copy-closure failed to connect.
