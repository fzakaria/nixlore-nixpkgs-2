From: "thatsmydoing" <thatsmydoing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dockerTools: add streaming image support, improve speed and reduce IO
Date: Thu, 06 Aug 2020 09:59:12 +0000
Message-ID: <91084.c669834938@nixpkgs.nixlore.dev>
In-Reply-To: <91084@nixpkgs.nixlore.dev>
References: <91084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91084#issuecomment-669834938
X-GitHub-Login: thatsmydoing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running the following:
```
{ pkgs }:

with pkgs;

dockerTools.buildLayeredImage {
  name = "test";
  tag = "latest";
  contents = [ busybox ];
  extraCommands = ''
    mkdir -m 1777 tmp
  '';
  config.Cmd = [ "stat" "/tmp" ];
}
```
results in
```
  File: /tmp
  Size: 4096            Blocks: 8          IO Block: 4096   directory
Device: 24h/36d Inode: 1720124     Links: 2
Access: (0555/dr-xr-xr-x)  Uid: (    0/ UNKNOWN)   Gid: (    0/ UNKNOWN)
Access: 2020-08-06 09:52:00.000000000
Modify: 1970-01-01 00:00:01.000000000
Change: 2020-08-06 09:52:00.000000000
```

The main difference is that previously, the layer tar is made as part of the `runCommand` so permissions can be preserved as they were. Now that it's only built as a store path, the permissions get reset by nix and then the layer tar is made.
