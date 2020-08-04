From: "heapslip" <heapslip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Applications linked against fontconfig 2.12 do not see fonts on nixos-unstable
Date: Tue, 04 Aug 2020 08:19:57 +0000
Message-ID: <94073.c668455351@nixpkgs.nixlore.dev>
In-Reply-To: <94073@nixpkgs.nixlore.dev>
References: <94073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94073#issuecomment-668455351
X-GitHub-Login: heapslip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh hooray, did we finally update our fontconfig?? Thank you! 
> 
> @heapslip: are your alacritty/etc also built from nightly, or are they from elsewhere (your user profile, for example)?
> 
> Reason I ask is because, well in words from a comment on the PR upgrading fontconfig (#73795):
> 
> > Only if we care for people using apps build against Nixpkgs’s fontconfig 2.12 on NixOS system with fontconfig 2.14.
> 
> Which is to say, if you're on NixOS with the new fontconfig ("nightly"), then apps from nixpkgs using older fontconfig will have this problem (I believe).
> 
> This may happen if your terminals aren't/weren't built from nixpkgs with the new fontconfig...
> 
> As for what NixOS/Nixpkgs should do about this ("how much is this a problem" / "can we fix it easily or at least smooth the transition of users in similar situations?") I second the cc to @jtojnar who probably has the best understanding of the situation and possibilities.
> 
> Meanwhile, confirming that the cause of the issue would be good (see if it is indeed using apps from nixpkgs before the bump).
> 
> Something like the following should do the trick:
> `nix-store -qR $(readlink -f $(which alacritty))|grep fontconfig`
> 
> EDIT: @jtojnar's github status suggests he's AFK for the week or so, FYI :)

Thanks for the reply! Sorry for the delay and not filling the template appropriately.
Everything was installed from unstable in my case, will try to switch back to unstable and test again / provide more information today.
