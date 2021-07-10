From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claws-mail: 3.17.8 -> 4.0.0
Date: Sat, 10 Jul 2021 12:04:22 +0000
Message-ID: <129833.c877627235@nixpkgs.nixlore.dev>
In-Reply-To: <129833@nixpkgs.nixlore.dev>
References: <129833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129833#issuecomment-877627235
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that the right approach to aliasing would be to rename claws-mail-gtk3 to claws-mail and add an alias claws-mail-gtk3 = claws-mail, since users are expected to prefer the names from all-packages.nix to the names from aliases.nix.

Well, you're right about that, I guess.

My train of thought was that the `…/claws-mail/default.nix` derivation is used twice since both versions are the latest now. But since the major version three branch is probably going to be EOL in the long run, we should also treat it that way.

I have updated the PR so that `claws-mail` is the major version four, `claws-mail-gtk3` is an alias for `claws-mail` and finally `claws-mail-gtk2` points to the major version three release branch.

> I have email accounts at different providers, and unfortunately this update breaks automatic authentication with one of them, namely Yandex (authentication fails with invalid credentials error). I am going to investigate this, but a workaround is to select plaintext authentication on the receiving tab of the account settings.

I'd be interested if this occurs with both 3.18.0 and 4.0.0. However, I guess this is an upstream issue.
By the way, the [changelog](https://claws-mail.org/NEWS) mentions support for OAuth2, which might be related or could be an alternative for your setup.
