From: "eggert" <eggert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] coreutils: Disable SEEK_HOLE due to corruption
Date: Thu, 28 Oct 2021 08:14:12 +0000
Message-ID: <143097.c953607102@nixpkgs.nixlore.dev>
In-Reply-To: <143097@nixpkgs.nixlore.dev>
References: <143097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143097#issuecomment-953607102
X-GitHub-Login: eggert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My guess is that coreutils is the victim of a kernel or filesystem bug here. If so, that bug really needs fixing as other programs use lseek+SEEK_DATA too. See [my comment in GNU coreutils Bug#51433](https://bugs.gnu.org/51433#11).
