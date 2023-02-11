From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyside2: Add qt3d to buildInputs
Date: Sat, 11 Feb 2023 00:54:12 +0000
Message-ID: <215729.c1426540439@nixpkgs.nixlore.dev>
In-Reply-To: <215729@nixpkgs.nixlore.dev>
References: <215729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215729#issuecomment-1426540439
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the build failures:
* `python311Packages.pyside2` and friends were never supported because [upstream does not support Python > 3.10](https://bugreports.qt.io/browse/PYSIDE-1864). I've taken the liberty of disabling pyside2 for Python 3.11 and later. It looks like the Red Hat folks backported some patches (see [the bug report](https://bugzilla.redhat.com/show_bug.cgi?id=2025599), but I'm not sure whether that's worth the hassle).
* `python310Packages.napari` was previously broken (upstream requires `napari-svg>=0.1.6`, but we only have `0.1.5` at the moment

In summary, there are no new build failures due to this PR.
