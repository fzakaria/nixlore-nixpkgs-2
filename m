From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Configuring airscan (sane) stopped working
Date: Thu, 22 Dec 2022 15:17:37 +0000
Message-ID: <207262.c1362962131@nixpkgs.nixlore.dev>
In-Reply-To: <207262@nixpkgs.nixlore.dev>
References: <207262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207262#issuecomment-1362962131
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since this worked before, doesn't that mean airscan isn't using `$SANE_CONFIG_DIR`, and instead hardcodes `/etc/sane.d`?

According to `man sane-airscan` it's using the enviroment variable `$SANE_CONFIG_DIR` first, then falling back to `/etc/sane.d`.

I guess that means in nixos 22.05 it was reading both the airscan.conf found in $SANE_CONFIG_DIR (/nix/store/...) and then also /etc/sane.d/airscan.conf?

I guess we can bring back the old behaviour by just pointing `$SANE_CONFIG_DIR` to `/etc/sane-config` or something instead of `/etc/sane.d`. Thoughts?
