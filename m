From: "opl-" <opl-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Programs.steam missing Network Transfer firewall port option.
Date: Thu, 06 Jul 2023 14:16:32 +0000
Message-ID: <238305.c1623765338@nixpkgs.nixlore.dev>
In-Reply-To: <238305@nixpkgs.nixlore.dev>
References: <238305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238305#issuecomment-1623765338
X-GitHub-Login: opl-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following makes local transfers work on my machine:

```nix
programs.steam = {
  enable = true;
  remotePlay.openFirewall = true;
};
networking.firewall.allowedTCPPorts = [ 27040 ];
```

The port was taken from this Steam community comment: https://steamcommunity.com/groups/SteamClientBeta/discussions/0/3775742015034590856/#c3827537203130812127
