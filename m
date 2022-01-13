From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shunit2: 2019-08-10 (unstable) -> 2.1.8 and use resholvePackage
Date: Thu, 13 Jan 2022 15:16:14 +0000
Message-ID: <154169.c1012231193@nixpkgs.nixlore.dev>
In-Reply-To: <154169@nixpkgs.nixlore.dev>
References: <154169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154169#issuecomment-1012231193
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the change! It's impressive to me that `resholve` was able to check `shunit2`, as I always thought it's a shell script full of magic :).
> 
> I like the new result, as it made the derivation less dependent on rest of the system. I should've packed it alongside with `ncurses` and `grep` and stuff; but it's hard to grab all runtimr dependencies. I'm glad that `resholve` made those mistakes errors.

Thanks--yes. They're easy to miss. resholve has turned up missing dependencies (even without counting coreutils) in nearly every shell package I've looked at converting so far.

> One drawback I see is that we are now depending on the "implementation details" of `shunit2`, which might make future maintenance harder. I added this derivation without reading a single line of `shunit2`'s source code, but obviously you had to read and understand it; and the future maintainers will need to do the same.

Yes, there is a trade off. For posterity, I didn't have to read anywhere near the full 1200+ line script. It's mostly just searching around and skimming a couple dozen lines to understand how the small number of identifiers that resholve complains about are used.

> I currently am not actively maintaining this package (I should remove myself as the maintainer these days), so I want to defer the decision to @cdepillabout .
> @abathur How about removing me and @utdemir as maintainers, adding yourself, and then fixing up this derivation as you see fit?

I can update the maintainers. I'd prefer to retain anyone who still has uses of shunit2 (I know @utdemir [has one](https://github.com/utdemir/h/blob/de3146517793f3710195cb26290fa7e865008c57/test.sh)! 😁), since you'll still be able to validate that future updates don't break your uses if I'm not able to respond for some reason. (My only personal dependency on shunit2 so far is a very, very trivial one in resholve's own "nix" demo.)

While searching, I noticed that @kayhide also has a few public uses of shunit2--perhaps they'd be open to me adding them, as well?
