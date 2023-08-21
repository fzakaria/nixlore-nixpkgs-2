From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] texlive: create scope
Date: Mon, 21 Aug 2023 09:22:07 +0000
Message-ID: <250416.c1685964907@nixpkgs.nixlore.dev>
In-Reply-To: <250416@nixpkgs.nixlore.dev>
References: <250416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250416#issuecomment-1685964907
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That makes sense.

Unfortunately, getting the splicing to work in combination with the compatibility fixups that reinsert the packages into the toplevel is not particular easy. Just doing what everyone else does (defining the other splices "from the top" as `pkgsBuildBuild.texlive` etc (for example with generateSplicesForMkScope) results in infinite recursion. The idea I had to work around this is to explicitly define the other splices via `pkgsBuildBuild.callPackage ./. {}` and moving the compatibility fixups to another file -- with the drawback being that modifications to texlive via overlays don't propagate to the other splices.

Can you think of a better solution?

I have code for this lying around, I hope it is somewhat rebasable :D
