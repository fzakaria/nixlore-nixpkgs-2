From: "yurkobb" <yurkobb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: rewrite using fhs-user-env approach
Date: Mon, 09 Nov 2020 08:00:05 +0000
Message-ID: <103156.c723837724@nixpkgs.nixlore.dev>
In-Reply-To: <103156@nixpkgs.nixlore.dev>
References: <103156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103156#issuecomment-723837724
X-GitHub-Login: yurkobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi and thanks for working on this!

I think maybe it would be safer to just issue an error and exit if there is a previous TBB in a users' $HOME rather than nuking it.

Although Tor Browser is very much about resetting to a clean state frequently, there are valid use cases for storing some long-term data in the profile, like bookmarks. Users with stored bookmarks might want to export them first.
