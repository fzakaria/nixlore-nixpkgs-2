From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.hnix: unbreak
Date: Fri, 14 May 2021 10:53:33 +0000
Message-ID: <122706.c841170336@nixpkgs.nixlore.dev>
In-Reply-To: <122706@nixpkgs.nixlore.dev>
References: <122706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122706#issuecomment-841170336
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the question of what deps expose in the env is important. But as we see, indeed - only direct dependencies get exposed & Nix would hide all others.
So far, I do not know about cases or can not imagine how packages (not even module level) compiled with different dependency versions & hard linked by Nix, how those can influence dependent packages that use other hard-linked library.

The main difference between library branches in Haskell is difference in API interface. But that is fully covered by the strong type system & the CPP preprocessor. So this case of compatibility fully is covered by Haskell.

If there can be real problems of misalignment between versions during compilations - then that issue is not raised only for Haskell, as then it touches Nix design & Nixpkgs practise as a whole.

---

Overall, I can imagine there could be some optimization limitations, if GHC for example `V1Lib.func ... V2Lib.func`, and because they implemented differently - it can not optimize them. But as I understand GHC would use/recieve dependencies code already in precompiled form and library functions used generally would not propagate through transitive package.

So for me it is hard to imagine the case when Haskell library dependency versions metter much. My knowledge of GHC is limited, and there can be some details & cases of such.

---

While when some out-of-band Nixpkgs package versions are removed - maintainer or itself checks what packages use/used it, or Nix language explicitly notifies maintainer to remove according overrides, which helps with in-time maintainence.

But I would consider patching as maybe a better practice and would look at the practice of its application. But patches can be left beyound their cause and intruduce side-effects, & in time people can loose the track of causes of what patch does and why it is there. Especially since patches are technology & language dependent processes. As it happens with myself in a couple of packages I maintain in Nixpkgs. As I see patches are still not handled structurally, no RFC or structural functions to add them, to help with their maintenance.

Thou, I still evaluating the approaches.
