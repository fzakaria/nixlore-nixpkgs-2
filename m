From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adopt a convention for a *persistent* mutable systemd unit directory.
Date: Tue, 13 Apr 2021 13:43:29 +0000
Message-ID: <119306.c818746880@nixpkgs.nixlore.dev>
In-Reply-To: <119306@nixpkgs.nixlore.dev>
References: <119306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119306#issuecomment-818746880
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a side note, this led to a bit of an insidious issue that I only figured out just now. Turns out that extra-container and declarative containers use the same thing to generate files, but since the systemd-mutable directory was removed from the search path, the services started using the container unit template from the system, which only coincidentally worked, because it had the same content.

Things became very confusing once I diverged from the system template and couldn't figure out why my containers weren't reacting.


@aanderse why not just have a standard directory for this? Why fragment unnecessarily? - and if someone really wants to do their own directory off somewhere, they can - but wouldn't you like something more sensible 99% of the 5% of the time?

My specific problem is that I can just nix-shell -p extra-container without changing the config. It's not necessarily a huge deal, but neither is just having a default. I don't know why this is the hill I want to die on but it feels like a better design decision to me.
