From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gnupg: fix gpg-agent when pinentryFlavor is null
Date: Fri, 30 Jun 2023 12:37:49 +0000
Message-ID: <240708.c1614593012@nixpkgs.nixlore.dev>
In-Reply-To: <240708@nixpkgs.nixlore.dev>
References: <240708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240708#issuecomment-1614593012
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a commit that fixes the documentation for `pinentryFlavor`.

The old docs said:

> If not null, the path to the pinentry binary will be passed to gpg-agent via commandline and thus overrides the pinentry option in gpg-agent.conf in the user's home directory.

You don't need to set it to null any more for your user config to take precedence.

However, I think it's still reasonable to be able to remove the config entry by passing null.
