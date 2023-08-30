From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sudo-rs: init at 0.2.0
Date: Wed, 30 Aug 2023 22:50:52 +0000
Message-ID: <252418.c1699955820@nixpkgs.nixlore.dev>
In-Reply-To: <252418@nixpkgs.nixlore.dev>
References: <252418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252418#issuecomment-1699955820
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbraud: you'll need [a patch like this](https://github.com/R-VdP/sudo-rs/commit/a44541dcb36b94f938daaed66b3ff06cfc1c2b40) to make it work with our security wrappers. I'll be submitting this upstream but I need some time to do a proper write-up and finish the testing.

You'll also need to create an additional PAM service, called `sudo-i` for login shells using sudo, see [here](https://github.com/memorysafety/sudo-rs/blob/9a7f38fbddc59f40a5e0a57555131b36e09811e4/src/sudo/pam.rs#L114).

And we need to disable a bunch of stuff in the sudoers file that is not supported yet, things like `SETENV` and the user-specific `Defaults` that are included by the terminfo module.

This will need some testing as well. I think it would be nice to either extend or semi-duplicate the existing sudo nixos test.
