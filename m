From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcc: devendor libbpf
Date: Thu, 01 Apr 2021 00:27:55 +0000
Message-ID: <118121.c811553151@nixpkgs.nixlore.dev>
In-Reply-To: <118121@nixpkgs.nixlore.dev>
References: <118121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118121#issuecomment-811553151
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 
> seems to build fine for all kernels.

That's ... surprising? it's using e.g. `BPF_MAP_TYPE_TASK_STORAGE` that should come with 5.11 kernel headers?!

. . .
. . .
ok so it looks like glibc also redefines the same types, and bcc ends up using these instead of linux's headers, so this works fine.
I'm appalled at the duplication there but it works in our favor, so I'm happy with this PR now. Thanks for checking, I was so convinced it wouldn't work that I didn't take the time to try..
