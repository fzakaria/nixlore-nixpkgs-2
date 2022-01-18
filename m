From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.diskdev_cmds: fix build on m1 by bumping xnu version
Date: Tue, 18 Jan 2022 06:03:20 +0000
Message-ID: <155077.c1015096513@nixpkgs.nixlore.dev>
In-Reply-To: <155077@nixpkgs.nixlore.dev>
References: <155077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155077#issuecomment-1015096513
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started this late, since I figured I would want to walk away while it ran, but I went ahead and stopped it since diskdev_cmds failed pretty quickly:

```
$ nix log /nix/store/zr4fpg61f6xz39bv71058ibksh256vi4-diskdev_cmds-593.drv
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/wysbq6qqajpr64vnkdnjjrr35qdrvpsw-diskdev_cmds-593.tar.gz
source root is diskdev_cmds-593
setting SOURCE_DATE_EPOCH to timestamp 1499744604 of file diskdev_cmds-593/vsdbutil.tproj/vsdbutil_main.c
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
unpacking source archive /nix/store/n9wjh331dsm1x04q5wxh0lk9zk8clacl-Libc-1158.50.2.tar.gz
unpacking source archive /nix/store/58mgs7ibfmbfsn5qc1ljv2s7bvi8rncw-xnu-3789.70.16.tar.gz
cp: missing destination file operand after 'arm'
```

I'll try to check back in before bed just in case there's another... :)
