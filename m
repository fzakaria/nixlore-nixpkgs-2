From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sudo-rs: init at 0.2.0
Date: Thu, 31 Aug 2023 09:26:24 +0000
Message-ID: <252418.c1700684567@nixpkgs.nixlore.dev>
In-Reply-To: <252418@nixpkgs.nixlore.dev>
References: <252418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252418#issuecomment-1700684567
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @nbraud: you'll need [a patch like this](https://github.com/R-VdP/sudo-rs/commit/a44541dcb36b94f938daaed66b3ff06cfc1c2b40) to make it work with our security wrappers. I'll be submitting this upstream but I need some time to do a proper write-up and finish the testing.

Thanks a bunch.  I was looking as doing something similar once I started working on a NixOS module, but I'm just as glad you beat me to it.  ^^

> You'll also need to create an additional PAM service, called `sudo-i` for login shells using sudo, see [here](https://github.com/memorysafety/sudo-rs/blob/9a7f38fbddc59f40a5e0a57555131b36e09811e4/src/sudo/pam.rs#L114).
> 
> And we need to disable a bunch of stuff in the sudoers file that is not supported yet, things like `SETENV` and the user-specific `Defaults` that are included by the terminfo module.
>
> This will need some testing as well. I think it would be nice to either extend or semi-duplicate the existing sudo nixos test.

That was pretty-much my plan, but I wanted to defer that to a follow-on PR, splitting the generic nixpkgs work and the NixOS-specific one.

Testing-wise, for now I focused on getting `sudo-rs`' Rust tests to pass, but my goal in the long run is to have both the test(s) for NixOS' `sudo` module, as well as `sudo-rs`' own [compliance tests]... if I can find a reasonable way to make them run under NixOS (they make _all the path assumptions_)

For the former, it looks like `sudo`'s “strict” testcase should work “as is” once the necessary module work is in place, but I'll need to check whether `sudo-rs` can handle the `machine` testcase's rules & config.  Either way, I'll also need to test that the module asserts properly when given config `sudo-rs` cannot handle, rather than silently produce a configuration where users cannot use `sudo` anymore.

[compliance tests]: https://github.com/memorysafety/sudo-rs/tree/main/test-framework#readme
