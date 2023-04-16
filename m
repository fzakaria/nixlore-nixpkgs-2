From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot rewrites all boot files on every rebuild.
Date: Sun, 16 Apr 2023 20:28:52 +0000
Message-ID: <226168.c1510478720@nixpkgs.nixlore.dev>
In-Reply-To: <226168@nixpkgs.nixlore.dev>
References: <226168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226168#issuecomment-1510478720
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But what is the intended behaviour here, do we really wish to change the secrets embedded in old generations?
I'd expect those generations to be untouched, so that I can reliably go back to an old generation and have it boot like it did when I created it.

So I'd say that we only want to append the secrets to the new generations, which would avoid the issue of appending twice. We could simply pass `known_paths` to `write_entry` and don't append the secrets if the path is known. WDYT?

Is the current behaviour documented anywhere?

We could also offer an easy script to copy old initrds over with new secrets, but I think that such an operation, which modifies existing generations, should be an explicit action.
