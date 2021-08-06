From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.twisted: 20.3.0 -> 21.7.0
Date: Fri, 06 Aug 2021 22:34:56 +0000
Message-ID: <132900.c894550540@nixpkgs.nixlore.dev>
In-Reply-To: <132900@nixpkgs.nixlore.dev>
References: <132900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132900#issuecomment-894550540
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also breaks `python3Packages.txtorcon`, tests failing with e.g.:
> 
> ```
> >           result.addSkip(self, skipReason)
> E           TypeError: Skipped expected string as 'msg' parameter, got 'bool' instead.
> E           Perhaps you meant to use a mark?
> 
> 
> /nix/store/73djff0qryqiv6djqysjwylkqwlvmsp3-python3.9-Twisted-21.7.0/lib/python3.9/site-packages/twisted/trial/_synctest.py:1024: TypeError
> ```

Upstream is working on a fix for this - https://github.com/meejah/txtorcon/pull/351
But also they told me that txtorcon test suite is not typically run with pytest but with trial.

So is the right thing to do to wait for a txtorcon fix to be released, then upgrade txtorcon, then upgrade twisted?
