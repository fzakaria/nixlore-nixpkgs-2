From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: noto-fonts-cjk: does not display correctly since #166600
Date: Mon, 16 May 2022 17:19:46 +0000
Message-ID: <171976.c1127933245@nixpkgs.nixlore.dev>
In-Reply-To: <171976@nixpkgs.nixlore.dev>
References: <171976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171976#issuecomment-1127933245
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon further thought, I think a temporary revert would be the safest option. Fonts not rendering is a pretty critical bug, especially for a font like Noto which is a popular choice for a system default. It would be best for users if they can just search for Noto CJK on https://search.nixos.org and get a single result that works. This way, when the time comes, we can just switch back to variable fonts transparently without having to deprecate packages or require changes in user configuration. It would be a different matter if Discord is the only affected application, but that's probably not the case since there are multiple other non-free Electron packages in Nixpkgs.
