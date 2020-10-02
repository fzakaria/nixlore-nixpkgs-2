From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: use the same wxGTK version for KiCad and for wxPython
Date: Fri, 02 Oct 2020 16:47:55 +0000
Message-ID: <98634.c702840495@nixpkgs.nixlore.dev>
In-Reply-To: <98634@nixpkgs.nixlore.dev>
References: <98634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98634#issuecomment-702840495
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm not sure if scripting support on unstable currently doesn't work, it could just be the python shell popup window that's not working  
(the popup shell has been fixed with #98951)
if scripting works even without the popup shell, #88923 should work even with the current mismatch (this is untested)

my current assumption is that a runtime mismatch of wxPython and wxWidgets only breaks the GUI elements of scripting support  
with the admitted bias that that is the only failure i know how to detect

> It seems to me wxPython is more picky about the wxWidgets version it gets compiled with/against, than KiCad

which is why passing a quasi random wxWidgets to wxPython seems like a good way to break wxPython, and kicad along with it  

but between kicad, kicad-unstable and getting either to work on darwin, and wxPython's continuing use of non-release wxWidgets  
it seems to me that carefully composing wxPython in the kicad package is indeed a fair way forward

unless someone can figure out how to resolve these things in the wxPython package, then maybe you can pass wxGTK31 into wxPython, and use wxPython.wxwidgets
