From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/hidpi: Harmonise default with documented recommendations
Date: Tue, 21 Mar 2023 11:22:47 +0000
Message-ID: <194594.c1477665631@nixpkgs.nixlore.dev>
In-Reply-To: <194594@nixpkgs.nixlore.dev>
References: <194594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194594#issuecomment-1477665631
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit f03716715f663f1c45056b7df450cf1b7386181b `nixos/hidpi: Disable anti-aliasing` broke font rendering for me. Picture: 
![2023-03-21-11-02-45](https://user-images.githubusercontent.com/226650/226590869-afc05374-23db-42d2-8c98-3b3fa89adc78.png)

Two windows have different aliasing settings. Guess which is which. The application is an `alacritty` on `sway` on a display with `3840x2160` resolution. The font is `family: Liberation Mono size: 11.5`.

Note how individual pixels stick out of `c` and `m` letters.

I can see very similar font corruption in `firefox` (`Liberation 16` fonts).

Are you sure disabling aliasing is a reasonable thing to do? Should I reconfigure my fonts instead to get rid of it?
