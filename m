From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slimserver >= 7.9.2 fails to install plugins due to a missing dependency (Net::HTTPS::NB)
Date: Tue, 12 Jan 2021 20:32:24 +0000
Message-ID: <108617.c758933336@nixpkgs.nixlore.dev>
In-Reply-To: <108617@nixpkgs.nixlore.dev>
References: <108617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108617#issuecomment-758933336
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I discovered two more things:

- I still had a custom version of `slimserver/default.nix` linked into my configuration (I had tried if the latest version (8.1.0) would fix this issue). If anyone is wondering why the lines above all reference this version: That's why. The issue is the same for 7.9.2, though.
- The CPAN file I linked to above is stripped from the repository, so that can't have been the reason.

As another way to approach this, I'm currently trying to somehow discover the difference in my x64 box compared to the Raspberry Pi. Further looking at the code of slimserver, I discovered  [this line](https://github.com/Logitech/slimserver/blob/7938c061194816970c05fcfdd9607bf359f532ca/Slim/Networking/Async/HTTP.pm#L21). From the way this code seems to work, I'm guessing that `IO::Socket::SSL` actually isn't the problem here -- the reason might simply be another error in `Net::HTTPS::NB`.
