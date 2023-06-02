From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/smokeping: fix smokeping symbolic links
Date: Fri, 02 Jun 2023 07:38:33 +0000
Message-ID: <227203.c1573294783@nixpkgs.nixlore.dev>
In-Reply-To: <227203@nixpkgs.nixlore.dev>
References: <227203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227203#issuecomment-1573294783
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also seeing this breakage after the 23.05 upgrade. `ln -sf` is dereferencing the target (/css is a directory) and attempting to add a new symlink inside. Changing to `ln -snf` (adding `--no-deference`) should be the minimal fix.
