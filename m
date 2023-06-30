From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gnupg: fix gpg-agent when pinentryFlavor is null
Date: Fri, 30 Jun 2023 12:43:09 +0000
Message-ID: <240708.c1614598772@nixpkgs.nixlore.dev>
In-Reply-To: <240708@nixpkgs.nixlore.dev>
References: <240708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240708#issuecomment-1614598772
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> via commandline and thus overrides the pinentry option in gpg-agent.conf in the user's home directory.

Oh, I see.

> You don't need to set it to null any more for your user config to take precedence.
> However, I think it's still reasonable to be able to remove the config entry by passing null.

Personally, I would simplify the implementation by removing `null`. A pinentry program must be set anyway and the option wasn't super clear about this. If you don't care about what the default is, it's fine, if you care because you want to provide your one manually, just do so in your home and it's still fine.
