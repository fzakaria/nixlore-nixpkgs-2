From: "dsg22" <dsg22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: Enable content sandbox and hardened malloc
Date: Fri, 05 Nov 2021 23:24:52 +0000
Message-ID: <144810.c962276341@nixpkgs.nixlore.dev>
In-Reply-To: <144810@nixpkgs.nixlore.dev>
References: <144810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144810#issuecomment-962276341
X-GitHub-Login: dsg22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you find out when the comments were added? https://blog.andrewray.me/a-better-git-blame/

Yes, hardened malloc was disabled in:
https://github.com/NixOS/nixpkgs/commit/45e2ff349fab
This references:
https://github.com/NixOS/nixpkgs/issues/86356

The repro there is to visit `about:support`, which crashed the tab for the reporter. This does not happen for me.

The content sandbox was disabled in:
https://github.com/NixOS/nixpkgs/commit/69e3817eb64c
This references:
https://github.com/NixOS/nixpkgs/issues/27759

In this case all tabs should crash. This does not happen for me. I have tor browser installed through `environment.systemPackages` but I doubt that makes any difference.

Even if these were still issues, they would not warrant these solutions (especially the content sandbox disabling).
