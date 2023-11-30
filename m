From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] serioussam: init at 1.10.6b
Date: Thu, 30 Nov 2023 20:12:47 +0000
Message-ID: <249156.c1834475883@nixpkgs.nixlore.dev>
In-Reply-To: <249156@nixpkgs.nixlore.dev>
References: <249156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249156#issuecomment-1834475883
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > When I try to build it doesn't work with version 1.10.6b, probably because you didn't make a release for that one but only a tag. Did it work for you ?
> 
> Yes, everything works with the 1.10.6b tag. Building without release.

Lol I know why now. I didn't see that there is no "v" before the tag. I was trying to fetch v1.10.6b instead of 1.10.6b. Works now.

> > But why did you need to patch the source code to make it search for libvorbis ? It already works by adding it to the LD_LIBRARY_PATH env var. Since these kind of things are things related to Nix, I don't think we should patch the source code if we can avoid it. Though I would need the advice of someone more experienced with nixpkgs than me about this.
> 
> I didn't know the sound worked. After the build was interrupted due to a checksum, I simply started making a new package.

Ah ok then I will just keep my fix instead because it doesn't require a separate patch.

> There are no fundamental changes between version v1.10.6 and tag 1.10.6b. There are only commits for BSD platforms. The tag was made for them.
> 
> I think since the sound works, the simplest and most correct solution is to fix the checksum in the existing package.

My mistake, I corrected it on my side but forgot to push it. Now I've also updated to 1.10.6b.

Now that I've corrected the checksum, I've realized that I must have been still using an old version of serioussam instead of version 1.10.6, so I've restested it, and ... It works now ! Graphics work properly and I can finally play the game ! So this graphics bugs must have been in the older version. 1.10.6b works too of course. Not sure which one, but probably the one before, 1.10.5.

Also regarding this addition in the `meta.longDescription`
>       Please note that when installing the game on a system, all content of the original game is
>       required (including directories: Controls, Data, Demos, Help, and so on) in directories
>         ~/.local/share/Serious-Engine/serioussam(se).
I had already said above where to copy assets for each game, and gave links to where you list the exact assets required. So what was the point of this addition ?
