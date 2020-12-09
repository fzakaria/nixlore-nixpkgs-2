From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merge ungoogled-chromium back into the chromium expressions?
Date: Wed, 09 Dec 2020 19:24:41 +0000
Message-ID: <102965.c741994717@nixpkgs.nixlore.dev>
In-Reply-To: <102965@nixpkgs.nixlore.dev>
References: <102965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102965#issuecomment-741994717
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The main issue is that there's a bit of lag between chromium releases and ungoogled-chromium patchset releases.

Yes, that must be considered. I've implemented a draft in #106475 that let's us update chromium independently of ungoogled-chromium (updating ungoogled-chromium isn't automated yet but you basically only have to manually edit `upstream-info.json` by copying the information from the `stable` channel and manually update `ungoogled-patches` - it should also be easy to integrate this into `update.py` at a later time).

> So, updating the chromium expressions involves keeping them backwards compatible to whatever version ungoogled-chromium supports. I haven't been keeping up with the release timing, but my impression is that the lag is a few days to a week.

That should be doable. I'll try to constrain all relevant changes by a minimum or maximum Chromium version.
