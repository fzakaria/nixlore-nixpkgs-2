From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Swap file created by the module not compatible with Linux 5.7
Date: Sat, 13 Nov 2021 19:00:44 +0000
Message-ID: <91986.c968118717@nixpkgs.nixlore.dev>
In-Reply-To: <91986@nixpkgs.nixlore.dev>
References: <91986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91986#issuecomment-968118717
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cristian-rivera
adding logic for btrfs should be pretty simple but we need to figure out if the target location will be a file or a partition 
```
filesystem=$(touch testfile && stat -f -c %T testfile && rm testfile)
```
