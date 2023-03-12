From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: Fix invalid desktop files
Date: Sun, 12 Mar 2023 15:12:52 +0000
Message-ID: <220694.c1465224510@nixpkgs.nixlore.dev>
In-Reply-To: <220694@nixpkgs.nixlore.dev>
References: <220694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220694#issuecomment-1465224510
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > this looks good to me, but I don't have a machine with sufficient resources to build libreoffice at hand to test it.
> 
> This is exactly why I ask if it could be done in the wrapper!

Build time is a good point which I totally missed. I have moved the respective action into the wrapper. I'm not sure if this is the most elegant way possible (especially since we now manually handle every folder from the share and will need to update the list for every folder that gets added in the future), but it works and does not cause a rebuild of every LibreOffice version.

> I'm not sure the wrapper is the right place for this change, as the wrapper currently uses symlinks, and to change these lines in the `.desktop` files you'd have to be a bit more sophisticated in the wrapper and copy the files instead of symlinking.

We could also just loop over the `unwrapped share`, symlink everything but the applications directory. This would add some complexity when just talking about three folders in total, but would not add any extra burden for future maintenance.
