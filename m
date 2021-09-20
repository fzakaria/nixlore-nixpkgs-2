From: "dfordivam" <dfordivam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ghcjs: init at 8.10.7
Date: Mon, 20 Sep 2021 23:49:46 +0000
Message-ID: <137066.c923441464@nixpkgs.nixlore.dev>
In-Reply-To: <137066@nixpkgs.nixlore.dev>
References: <137066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137066#issuecomment-923441464
X-GitHub-Login: dfordivam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann I just managed to build ghcjs on Darwin, and the output turns out to be 3.9G
```
3.9G	/nix/store/d9frl6sh7iydrgrqz9hgxv1fvkhjgcff-ghcjs-8.10.7
```
Given this I looked back at the linux machine and figured out that my number were wrong due to zfs compression. This is the real value..

```
$ du -h --apparent-size  /nix/store/vqw115sfnwl3y514shqc0malc1aaqgfj-ghcjs-8.10.7/
3.9G    /nix/store/vqw115sfnwl3y514shqc0malc1aaqgfj-ghcjs-8.10.7/
```
