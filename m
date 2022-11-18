From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Yabridge and yabridgectl 4.0.2 not propagated? (still 3.8.1, out of date)
Date: Fri, 18 Nov 2022 01:07:03 +0000
Message-ID: <201702.c1319420392@nixpkgs.nixlore.dev>
In-Reply-To: <201702@nixpkgs.nixlore.dev>
References: <201702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201702#issuecomment-1319420392
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, it looks like you're installing yabridge through a module, which isn't tied down to specific nixpkgs version. Its version would be affected by whatever flake is importing the module, so you would have to update that flake instead.

If you ran `nix run --inputs-from <path-to-audio-plugins-nix> nixpkgs#yabridgectl -- --version`, you should get v4.0.2 (but that's not used in the home manager module)
