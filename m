From: "wietsedv" <wietsedv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiobookshelf: init module
Date: Fri, 29 Sep 2023 09:30:55 +0000
Message-ID: <245184.c1740589609@nixpkgs.nixlore.dev>
In-Reply-To: <245184@nixpkgs.nixlore.dev>
References: <245184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245184#issuecomment-1740589609
X-GitHub-Login: wietsedv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking good so far. Would be great to see this module included, and the use of DynamicUser instead of user creation (as discussed in https://github.com/NixOS/nixpkgs/pull/245184/files#r1272526191 )

I don't think that audiobookshelf should use a `DynamicUser` since it is supposed to touch files outside of `/var/lib`, your audiobook libraries. A dynamic user risks ownership issues when you disable and later re-enable the service. Moreover, in my particular use-case, I need to be able to change the user or group to my generic `media` user or group, so audiobook files are writable by multiple applications.

But this PR seems abandoned. I think I will create a new PR with my own module that I have been using for a while.
