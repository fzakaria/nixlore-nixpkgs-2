From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slack: add auto-updater script
Date: Thu, 05 Nov 2020 10:14:03 +0000
Message-ID: <102694.c722280794@nixpkgs.nixlore.dev>
In-Reply-To: <102694@nixpkgs.nixlore.dev>
References: <102694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102694#issuecomment-722280794
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are both confusing a few things:

1. @r-ryantm is supposed to run `passthru.updateScript`s (since https://github.com/ryantm/nixpkgs-update/pull/205 ), but IIRC it doesn't run it for unfree packages.
2. @mmahut the script added here, does something that @r-ryantm doesn't. [`nixpkgs-update`](https://github.com/ryantm/nixpkgs-update) has a limited number of methods to grab the latest version of a package:
   - [Repology](https://repology.org/)
   - GitHub releases.
   - Pypi releases
3. Repology, which is not the most established way to get the latest versions, is essentially based on what other distro's repos are doing, but it's not really reliable because it's a bit disconnected from true upstream.

Hence, the script added here is justified because in order to programmatically find out "what is the latest slack version available?", one has to scrap their website, and not look it up in in one of the sources mentioned above.
