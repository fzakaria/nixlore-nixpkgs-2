From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcv-rack: 1.1.6 -> 2.0.6
Date: Mon, 06 Dec 2021 17:54:38 +0000
Message-ID: <148479.c987014244@nixpkgs.nixlore.dev>
In-Reply-To: <148479@nixpkgs.nixlore.dev>
References: <148479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148479#issuecomment-987014244
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @ddelabru, these dependencies are submodules of the vcv-rack git repository. These submodules are pulled (or at least they should be?) by `fetchFromGitHub`. `nix-prefetch-url --unpack` will justly give a different hash, because the source will be different.

~~It seems at least the bot was able to build it fine~~ (no it didn't, because there's an unfree license in there), so I'm not really sure what is happening here. Could it be some nix version (2.4 vs per 2.4) at play here?

I'll try and reproduce the problem on another machine, so that I can investigate what is going wrong.
