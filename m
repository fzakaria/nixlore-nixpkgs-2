From: "80aff123-9163-4f3e-a93d-4a2f35af9be1" <80aff123-9163-4f3e-a93d-4a2f35af9be1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darkhttpd service: chroot option
Date: Fri, 15 Jan 2021 18:37:49 +0000
Message-ID: <103991.c761113259@nixpkgs.nixlore.dev>
In-Reply-To: <103991@nixpkgs.nixlore.dev>
References: <103991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103991#issuecomment-761113259
X-GitHub-Login: 80aff123-9163-4f3e-a93d-4a2f35af9be1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse Thank you for your reply!

Some thoughts:

> Depends how much `systemd` kool-aid you've drank. 

If the implementation is different or doesn't use systemd then it might not seem redundant for the kool-aid abstainers. I'd prefer to have the choice and I think adding this feature would only introduce a trivial amount of code to the darkhttpd service definition. 

> Seems like a redundant set of options to me, but then again I've drank quite a bit of `systemd` kool-aid...

A different implementation of the same thing is not necessarily redundant in my eyes but pragmatists may object. Additionally, it would make the darkhttpd service API a bit more complete/comprehensive.

If in the future NixOS decides to support an alternative init system (sounds like that might not happen for a very long time) that does not bundle a sandboxing feature then the darkhttpd chroot option might already be somewhat ready to go with providing that option or at the very least (given nobody ever cares to use the darkhttpd chroot option and always favor the systemd service over the native option) serve as documentation of a comprehensive api for darkhttpd.

What do you think? Could we have both? What do other people in the nix community think? I don't mind opening it up for further discussion on the discourse if we'd like to weigh the pros and cons and think through it more.
