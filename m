From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow Firefox telemetry
Date: Sun, 09 May 2021 03:53:48 +0000
Message-ID: <121826.c835662667@nixpkgs.nixlore.dev>
In-Reply-To: <121826@nixpkgs.nixlore.dev>
References: <121826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121826#issuecomment-835662667
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some detective work:
The librewolf browser seems to set `MOZ_TELEMETRY_REPORTING` to `0` at build time. The mozilla docs indicate that if this variable is not defined at build time will disable telemetry. So seems like every distribution needs to specifically enable this option for telemetry to work for their builds. Will test this later...

https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=librewolf
https://firefox-source-docs.mozilla.org/toolkit/components/telemetry/internals/preferences.html
