From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't execute any fish command after 21.05 rebuild.
Date: Wed, 20 Oct 2021 21:32:20 +0000
Message-ID: <142418.c948052450@nixpkgs.nixlore.dev>
In-Reply-To: <142418@nixpkgs.nixlore.dev>
References: <142418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142418#issuecomment-948052450
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry to hear you're having issues, but I need some more information to help out:

Do you have any fish config files (e.g. in `~/.config/fish`)? If so, please post them (here, if they're not too long, or in a separate gist).
Do you have any fish config managed by Nix? If so, please post the relevant config (here, if it's not too long, or in a separate gist).

The commit that introduced this error, https://github.com/fish-shell/fish-shell/commit/26c51817f273933f8267fbf83f0ad548166e2b9e, makes it sound like some singular argument is longer than the kernel itself allows. It's possible there's some file that fish wants to get out of the Nix store, but the entire path is too long (somehow?) and the kernel says "no".

EDIT: Something worth trying out would be to try past versions of fish and see if they all exhibit a similar problem.
