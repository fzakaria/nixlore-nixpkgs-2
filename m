From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsCross.wasi32.llvmPackages_{13,14}.libcxxabi: drop unappliable patch
Date: Mon, 21 Mar 2022 14:33:20 +0000
Message-ID: <165085.c1073974694@nixpkgs.nixlore.dev>
In-Reply-To: <165085@nixpkgs.nixlore.dev>
References: <165085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165085#issuecomment-1073974694
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cc @matthewbauer who introduced these for LLVM 8 in a4cfd500044617059d0cfbe804c6814151f7c7e4)

Thanks for fixing this!  Boo for copying forward patches without checking they at the very least apply.  I say this without being brave enough to check that I am not partially responsible :wink:.

Before removing them, do we know what they were for?

Fixing their application is easy, they still apply it's just we need to change the paths (something like 3fa78816b647f66e18da4a07b100f598386cd3e2).  So we can fix the build either way, making the question whether this patch is still useful (and perhaps: how far back did it stop being useful? -- removing it from 12 doesn't break the build, for example).

Looking at the patch, it seems its purpose is to stop LLVM from refusing to build on WASI since it's not recognized/blessed, builds succeeding without it make me doubt its utility... 

The changed file doesn't seem to propagate or end up in the outputs, AFAICT.  Maybe if I go back to when it was introduced that'll be clearer.

(There aren't other WASI build configurations we use/support that this might need these patches, right?)


---

Mostly LGTM although I'm curious about the patch, but removing it where it it's not needed would be nice but not necessary.
(if this unbreaks things for you we can clean house in a separate issue :))
