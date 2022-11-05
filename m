From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: add withSystemd option
Date: Sat, 05 Nov 2022 06:43:17 +0000
Message-ID: <161005.r1169368514@nixpkgs.nixlore.dev>
In-Reply-To: <161005@nixpkgs.nixlore.dev>
References: <161005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161005#pullrequestreview-1169368514
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

As long as we're not carrying heavy patches and what not, I don't see why we shouldn't offer the option to build without systemd.

I also don't buy the argument that, because other packages don't have the option (or it's named differently), we shouldn't allow single packages to make it optional.  
How else would we get to the point where all of those packages have the option? In one big chunk? That's one heck of an effort, would take forever to merge and would probably just bitrot.  
Names are trivial to change later when we get to a point where we standardise.

I'm also squarely in the camp that most people who don't want systemd on their system are misguided hipsters but I also acknowledge that there are valid use-cases where systemd simply isn't an option or a waste of space.    
You wouldn't want to include systemd when building an OCI container for example. That'd just be wasteful. This is totally a supported use-case in Nixpkgs (there's even a ASCIInema on the website IIRC) amd we should cater towards it if people are willing to maintain it or it's trivial to maintain for the rest of us.

@amjoseph-nixpkgs If you can gather a team of people who need/want packages without systemd who would be willing to maintain them, I wouldn't mind heavier patches than this either.

Btw, as a hack, you could also try using an overlay where `systemd = null;`. That should get filtered out of any buildInputs automatically.

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
