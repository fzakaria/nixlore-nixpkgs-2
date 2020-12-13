From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: replace wpa_supplicant with iwd in the (minimal) iso image
Date: Sun, 13 Dec 2020 13:14:39 +0000
Message-ID: <105560.c744006049@nixpkgs.nixlore.dev>
In-Reply-To: <105560@nixpkgs.nixlore.dev>
References: <105560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105560#issuecomment-744006049
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally, I'd be in favor of having `iwd` as well. However, just like @Ma27, I've also found issues with `iwd` dropping connectivity for a very brief but noticeable moment, and my university recently changed something in their 802.1X authentication, so that now, even if I add the cert manually in my `eduroam.8021x` config file, the connection still fails saying that the cert is invalid. The weird thing is, this happens even if I actively choose to ignore the cert.

So yes, it would seem that `iwd` 802.1X auth is broken, or perhaps the packaging in NixOS isn't right, since I don't have those issues with `wpa_supplicant`.
