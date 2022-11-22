From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findutils: Fix the build on Android by disabling hardening
Date: Tue, 22 Nov 2022 02:25:52 +0000
Message-ID: <202230.c1322931875@nixpkgs.nixlore.dev>
In-Reply-To: <202230@nixpkgs.nixlore.dev>
References: <202230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202230#issuecomment-1322931875
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm.  I changed the base to staging but I'm not sure this is the right thing to do.  This isn't meant to trigger a huge rebuild but now I see that it does.

I suppose this is because it introduces a change to `findutils` where `hardeningDisable` is now set to `""` but the intent was only to set `hardeningDisable` to `"fortify"` on `pkgsCross.aarch64-android.findutils`.

I copied this pattern from a similar fix in 0bf33f0e83d771f2ff819c543df2061a48e06d4d but there `hardeningDisable` gets a non-empty value in both branches.  Maybe there's a better pattern to use to avoid adding the empty string here?

I can imagine something like merging in a separate attrset that is either empty or defines `hardeningDisable = "fortify";` but I dunno if that's preferable or not.  Any suggestions?
