From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modprobe: add boot.initrd.extraModprobeConfig option
Date: Tue, 22 Feb 2022 16:30:20 +0000
Message-ID: <145013.c1047981497@nixpkgs.nixlore.dev>
In-Reply-To: <145013@nixpkgs.nixlore.dev>
References: <145013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145013#issuecomment-1047981497
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I read @dguibert's [comment](https://github.com/NixOS/nixpkgs/pull/54891#issuecomment-1033886115)
>`boot.extraModprobeConfig` need to be duplicated into `boot.initrd.extraModprobeConfig`

and think that that would not be very useful as then the two options would be identical.

And for your actual question @abbradar
> Can you elaborate on why do you think having full modprobe configuration in initrd can be problematic?


I thought that it wasn't a good idea, since the initramfs should be kept as small as possible, which is why there are many options like `boot.kernelModules` that have a `boot.initrd.` counterpart. But a few more lines of text in one file probably won't make a noticeable difference to the size of the initramfs and it might be worth it for less user confusion.
I also reviewed all the uses of the `boot.extraModprobeConfig` option in Nixpkgs and none of them had any benefit of being in the initrd.
I also saw the ugly solution for removing the firmware from that file in #54891 and didn't like it.
Another potential reason for having two separate options like in this PR is that there might be a modprobe option other than `firmware_class`, which also pulls in a large dependency. Some users may want to use such an option without putting it into the initrd. But I'm not aware of any such option.
Now there are four PRs, all aiming to do essentially the same thing: #54891, #64737, this one (#145013), #157839 and there is also issue #151771.
Now that two have been merged, we need to decide on one, as you said.
I used to like the two separate options more but now I think I'm kind of on the edge of preferring one option.
If we keep your PR and revert mine, I think your change should still be documented in the changelog and in the option description.
Does anyone else have any opinions on what should be done or any reasons against only having one option?
