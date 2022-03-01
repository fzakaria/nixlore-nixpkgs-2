From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: add darwin wrapper and wrap gvproxy
Date: Tue, 01 Mar 2022 14:40:44 +0000
Message-ID: <161130.c1055513955@nixpkgs.nixlore.dev>
In-Reply-To: <161130@nixpkgs.nixlore.dev>
References: <161130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161130#issuecomment-1055513955
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Really? I've tested this PR on top of #162243 and can confirm that with these changes podman machine can now mount a volume on macOS, which requires 9p on mac + a working gvproxy. 

```
$ podman machine init --volume /Users/yourusername:/mnt/yourusername
$ podman machine start
$ podman machine ssh
$ cd /mnt/yourusername
$ ls
```
