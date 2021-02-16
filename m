From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage1: chroot stage 2 init exists check so symlink resolve
Date: Tue, 16 Feb 2021 23:27:35 +0000
Message-ID: <111802.c780184133@nixpkgs.nixlore.dev>
In-Reply-To: <111802@nixpkgs.nixlore.dev>
References: <111802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111802#issuecomment-780184133
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did some even more thinking about this. The current code accepts a final symlink without verifying it. I could also just relax this to accept a symlink at any level in not too many lines

```
if ! ( IFS=/ target=$targetRoot; for next in "$stage2Init"; do
           target+=/$next; [ -L "$target" ] && break || [ -e "$target" ]
       end ); then
    echo "stage 2 init script ($targetRoot/$stage2Init) not found"	
    fail
fi
```
