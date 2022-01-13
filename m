From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shunit2: 2019-08-10 (unstable) -> 2.1.8 and use resholvePackage
Date: Thu, 13 Jan 2022 09:20:33 +0000
Message-ID: <154169.r851444729@nixpkgs.nixlore.dev>
In-Reply-To: <154169@nixpkgs.nixlore.dev>
References: <154169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154169#pullrequestreview-851444729
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the change! It's impressive to me that `resholve` was able to check `shunit2`, as I always thought it's a shell script full of magic :).

I like the new result, as it made the derivation less dependent on rest of the system. I should've packed it alongside with `ncurses` and `grep` and stuff; but it's hard to grab all runtimr dependencies. I'm glad that `resholve` made those mistakes errors.

One drawback I see is that we are now depending on the "implementation details" of `shunit2`, which might make future maintenance harder. I added this derivation without reading a single line of `shunit2`'s source code, but obviously you had to read and understand it; and the future maintainers will need to do the same. 

I currently am not actively maintaining this package (I should remove myself as the maintainer these days), so I want to defer the decision to @cdepillabout .
