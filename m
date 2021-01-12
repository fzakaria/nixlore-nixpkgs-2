From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slimserver >= 7.9.2 fails to install plugins due to a missing dependency (Net::HTTPS::NB)
Date: Tue, 12 Jan 2021 22:01:45 +0000
Message-ID: <108617.c759063999@nixpkgs.nixlore.dev>
In-Reply-To: <108617@nixpkgs.nixlore.dev>
References: <108617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108617#issuecomment-759063999
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally figured out why SSL seems to work on my x64 box as opposed to my Raspberry Pi 4: I hadn't realized that the raspi image uses `nixos-unstable`. My NAS runs `nixos-20.09`, which references an older version of `slimserver` -- 7.9.1 as opposed to 7.9.2.

From [comparing the two versions](https://github.com/Logitech/slimserver/compare/7.9.1..7.9.2), I discovered that v7.9.2 is the version that introduced the [CPAN/Net/HTTPS/NB.pm](https://github.com/Logitech/slimserver/blob/7938c061194816970c05fcfdd9607bf359f532ca/CPAN/Net/HTTPS/NB.pm) I mentioned earlier. Along with that, [Slim/Networking/Async/Socket/HTTPSSocks.pm](https://github.com/Logitech/slimserver/blob/7.9.2/Slim/Networking/Async/Socket/HTTPSSocks.pm) was added.

My guess is that the issue is somehow related to those changes, but I still wasn't able to figure out how or why. However, since the initial issue text is based on a lot of wrong assumptions, I'll update that.
