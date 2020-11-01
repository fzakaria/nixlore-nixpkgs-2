From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] kdeApplications: Use latest qt515 by default
Date: Sun, 01 Nov 2020 18:13:22 +0000
Message-ID: <101369.c720129702@nixpkgs.nixlore.dev>
In-Reply-To: <101369@nixpkgs.nixlore.dev>
References: <101369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101369#issuecomment-720129702
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking at it again, I think we may have gone too far regarding using aliases here. The applications should still be available from `all-packages.nix`, as long as the dependencies of each application are consistent.

I disagree. The issue is also explained in the commit message of b5c6505e63d - many attributes in `kdeApplications` are also used as inputs to other applications that use `libsForQt5.callPackage`, and are not part of that set. If we (at least in the meantime) don't use a `qt-applications.nix`, we can never be sure that inheriting them in `all-packages.nix` will not cause trouble to packages using these "applications" as inputs.

I guess we (I) could have filtered out what was aliased and what was inherited by inspecting each attribute in `kdeApplications` and check whether it is used as an input or not in any packages, but I concluded it'd be best to alias all of them, to put us as far as possible from this potential issue.
