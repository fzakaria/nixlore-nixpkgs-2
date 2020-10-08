From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] pythonPackages: use latest qt version instead of 5.14
Date: Thu, 08 Oct 2020 16:39:57 +0000
Message-ID: <99956.c705689707@nixpkgs.nixlore.dev>
In-Reply-To: <99956@nixpkgs.nixlore.dev>
References: <99956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99956#issuecomment-705689707
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar 

> > maestral-gui is fixed by this PR.
> 
> @SFrijters it's a bit surprising to hear. It seems to me that we should have included the changes in #99589 here, or at least it should be safer to do so.

Why do you think this is surprising? As far as I understand it, the problem was caused by the top-level `libsForQt` using 5.15 and `pyqt5` using 5.14, so my fix was to pin it back to `libsForQt514`. But if `pyqt5` now uses 5.15, it's all consistent, right?
Still, it does feel a bit fragile, if the top-level Qt version and the pythonPackages Qt version go out of sync?
I've skimmed through this discussion, but I don't know enough about the internals of the package sets to make a useful contribution.
