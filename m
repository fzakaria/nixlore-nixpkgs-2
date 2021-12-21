From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager-wait-online is not waiting for a connection to be ready
Date: Tue, 21 Dec 2021 22:06:52 +0000
Message-ID: <133063.c999125350@nixpkgs.nixlore.dev>
In-Reply-To: <133063@nixpkgs.nixlore.dev>
References: <133063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133063#issuecomment-999125350
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Arch does fix this: [wiki.archlinux.org/title/NetworkManager#NetworkManager-wait-online](https://wiki.archlinux.org/title/NetworkManager#NetworkManager-wait-online)

its in the wiki so they dont do it by default


if someones wants to do this they can do 
```nix
systemd.services.NetworkManager-wait-online = {
  serviceConfig.ExecStart = [ "" "${pkgs.networkmanager}/bin/nm-online -q" ];
};
```
