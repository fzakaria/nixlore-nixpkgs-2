From: "guillaumecherel" <guillaumecherel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mblaze: fix mcom to use file utility.
Date: Tue, 25 Aug 2020 11:08:30 +0000
Message-ID: <94881.c679959328@nixpkgs.nixlore.dev>
In-Reply-To: <94881@nixpkgs.nixlore.dev>
References: <94881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94881#issuecomment-679959328
X-GitHub-Login: guillaumecherel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realized that the wrapping the script `mcom` broke the behaviours of the symlinks to it `mrep`, `mbnc` and `mfwd`. The reason is that mcom's behaviour depends on the value of $0, which normally changes when mcom is called through one of its symlink. The wrapper broke this. I wrapped mcom and its symlinks to fix this.
