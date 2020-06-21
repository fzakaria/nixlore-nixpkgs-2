From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] [20.03] Backport linux latest and testing
Date: Sun, 21 Jun 2020 20:23:12 +0000
Message-ID: <91226.c647177076@nixpkgs.nixlore.dev>
In-Reply-To: <91226@nixpkgs.nixlore.dev>
References: <91226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91226#issuecomment-647177076
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This actually cause some build breakage for users of `linuxPackages_latest`, since it gets updated from 5.6 to 5.7 (and some modules don't build on that version).

We can undo that and keep `linuxPackages_latest` pointed at 5.6, even though that's not the latest anymore. But I'm not sure if 1) anyone uses `*_latest` in the release branch and 2) if it's worth changing since it's easily fixed by doing `s/linuxPackages_latest/linuxPackages_5_6/` in the user config.

I'm leaning towards "ship it as is" :-)
