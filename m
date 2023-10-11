From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prometheus-alertmanager: files owned by alertmanager:alertmanager are reset to root:root
Date: Wed, 11 Oct 2023 11:44:51 +0000
Message-ID: <259435.c1757500403@nixpkgs.nixlore.dev>
In-Reply-To: <259435@nixpkgs.nixlore.dev>
References: <259435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259435#issuecomment-1757500403
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue with file ownership has nothing to do with alertmanager or NixOS. This applies to any service run by systemd with `DynamicUser = true'. The user simply only exists when the service is running.

> As for whether to implement some kind of support for this use case (which I assume is not that uncommon?) or classify this as invalid/wontfix (*)… that’s your choice, obviously :)

If by “this use case” you mean DynamicUser = true, then we *could* throw a warning if ownership is set to a non-existent user when `users.mutableUsers = false'. With `mutableUsers = true', we obviously cannot know what users exist.

If you are referring to an easy way to substitute secrets in files, then there might be some prior-art in nixos. I just don’t know what exactly. The workaround I proposed is just that - a workaround.
