From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsa-udev-rules: fix compatibility with new Oryx
Date: Sun, 02 Oct 2022 12:08:20 +0000
Message-ID: <193912.c1264627759@nixpkgs.nixlore.dev>
In-Reply-To: <193912@nixpkgs.nixlore.dev>
References: <193912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193912#issuecomment-1264627759
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > [](https://github.com/zsa/wally/pull/113)
> 
> That PR is from 2021. This breaking change that I'm trying to fix was introduced 2 months ago.

Sorry thats my bad. I was following the link in my mentiond PR, as the url looked similar on the first view for me. But there i was to fast... :)


From the email conversation (if i read it right) it sounds like, that Robin (so the person from ZSA) will update the rules upstream, but likely will set it to `0664`. We should double check if thats working then and if yes we should check if thats also enough for our setup and update the wally package then to an unstable version. That would prevent that we have to maintain our own udev rules.

If we do add the plugdev group `users.groups.plugdev = { };` ([some other modules are doing the same](https://github.com/NixOS/nixpkgs/search?p=1&q=plugdev)) and the enduser adds themself to the plugdev group, we could use the upstream udev rules as soon as they are updated, or we then could just substitute the MODE from 0664 to 0666.

Edit: i have double checked, for me it works with adding the plugdev rule and adding myself to that group even when having 0664.
Edit2: the groups creation could then be done in the module, if its enabled.
