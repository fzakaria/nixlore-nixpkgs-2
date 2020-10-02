From: "hannesweisbach" <hannesweisbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: use the same wxGTK version for KiCad and for wxPython
Date: Fri, 02 Oct 2020 06:49:57 +0000
Message-ID: <98634.c702559545@nixpkgs.nixlore.dev>
In-Reply-To: <98634@nixpkgs.nixlore.dev>
References: <98634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98634#issuecomment-702559545
X-GitHub-Login: hannesweisbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, you are correct. I guess it is the tradeoff between fail-early and fail-late.

If you dont want/need scripting support just disable it - the KiCad derivation will behave just as before that change. But if it is enabled it better work (imo). What else is the point of `sciptingSupport`, if you get a version of KiCad where scripting doesn't work when you set `scriptingSupport = true`?

> do i understand it correctly the goal of this change is to make it easier to use `wxwidgets-kicad-macos`?

The point of this particular commit is making scripting work, if `scriptingSupport = true`. Or, at least, remove the failure mode where scripting fails because of a version mismatch between `wxPython.wxGTK` and the wxGTK version used to compile KiCad.
This is why `scriptingSupport = false` implies the old logic of selecting the wxGTK version.

Maybe the solution here is to disable `scriptingSupport` by default? Idk. Since it probably isn't working anyway?

> if so, i think it's probably best to add this change to #98538, which is where you want to use it?

It seems to me wxPython is more picky about the wxWidgets version it gets compiled with/against, than KiCad, which is why I added it here.
Be that as it may, does it matter which derivation fails? Ah, you're using Linux (Nix-OS?), right. So if it fails inside  #98538 it wouldn't affect you?
