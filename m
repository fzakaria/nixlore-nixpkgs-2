From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [WIP] chromium.withPackages/chromium-extensions: init
Date: Wed, 16 Sep 2020 04:29:27 +0000
Message-ID: <98014.c693162452@nixpkgs.nixlore.dev>
In-Reply-To: <98014@nixpkgs.nixlore.dev>
References: <98014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98014#issuecomment-693162452
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just in case it's interesting to you, I've started experimenting with this using the `bypass-paywalls-chrome` extension here: ce3d14d2e0e3be9b08e1e37821761df91a3b88e3
I also added a commit (b1ddc869537556c43ec747cc8051b0a1e9c0bd20) which automatically removes the `key` or `update_url` entry from the `manifest.json` if it exists. The `key` manifest entry is included `bypass-paywalls-chrome`, and since we aren't signing these extensions, we should remove the `key` if it exists. I expect other chromium extensions might have that issue as well.

I've also found that the `decentraleyes` extension loads into its "2.0 Says Hello" page every time I start `chromium`.  Normally this should only happen the first time, right?  Is this a side-effect of loading it as an unpacked extension?
