From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam error: bwrap: Can't chdir to /home/<username>: No such file or directory
Date: Tue, 18 Oct 2022 23:29:35 +0000
Message-ID: <196506.c1283133673@nixpkgs.nixlore.dev>
In-Reply-To: <196506@nixpkgs.nixlore.dev>
References: <196506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196506#issuecomment-1283133673
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After more investigating, it looks like it's caused by [containers/bubblewrap#520](https://github.com/containers/bubblewrap/issues/520) (incompatible output of `readlink -f`) and fixed by #181658
