From: "ChrisOboe" <ChrisOboe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opengl/3D Rendering on slic3r, super-slicer and super-slicer-staging broken
Date: Wed, 17 Nov 2021 22:05:04 +0000
Message-ID: <142937.c972123582@nixpkgs.nixlore.dev>
In-Reply-To: <142937@nixpkgs.nixlore.dev>
References: <142937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142937#issuecomment-972123582
X-GitHub-Login: ChrisOboe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Moredread in the past i used to install software (like slic3r, super-slicer and super-slicer-staging) via nix-env -i. I don't do this anymore, since i removed all the nix-channels and exlusively use flakes for my systems. 

But since i still had slic3r installed in my user environment and the user env has priority over the system one. So my system slic3r was never used. Only the outdated user one. 
As soon as i noticed that, i removed all the derivations from my user env, the system env slic3r was used and worked just fine. 

I still don't understand how this could lead to such a weird error, since even if slic3r from my user env was used, all the dependencies of it should also exist in the user env, and everything should be fine (except that it never receives updates). 
I assume that it's somehow indirectly related to the gpu driver, in the way that my modern system env mesa (or one of it's deps) gets loaded and the slic3r from my user env was linked against a incompatible older version, which couldn´t get loaded since the newer version was already in memory. 
But that's just a wild guess.
