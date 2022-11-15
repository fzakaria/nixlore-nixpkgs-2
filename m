From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox vaapi (mesa, amdgpu and intel)
Date: Tue, 15 Nov 2022 09:06:18 +0000
Message-ID: <201074.c1315001873@nixpkgs.nixlore.dev>
In-Reply-To: <201074@nixpkgs.nixlore.dev>
References: <201074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201074#issuecomment-1315001873
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could be it, I used firefox from unstable on nixos 22.05, but it works on some systems anyway (which is what puzzles me the most).
Also I tried the one from 22.05 in nix-shell as well with the same error, but this was probably due to gfx.blacklist.* lines saved in prefs.js due to the first failure, after removing those lines `sed -i -r "s/^.+gfx.blacklist.+//g" prefs.js` it works as intended (on nixos; I think there are still issues when using nixGL on another host system).
