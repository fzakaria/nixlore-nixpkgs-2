From: "liarokapisv" <liarokapisv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] viber: 16.1.0.37 -> 21.0.0.1
Date: Mon, 16 Oct 2023 15:31:48 +0000
Message-ID: <260580.c1764749493@nixpkgs.nixlore.dev>
In-Reply-To: <260580@nixpkgs.nixlore.dev>
References: <260580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260580#issuecomment-1764749493
X-GitHub-Login: liarokapisv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so apparently the issue is that Qt6's WebEngine looks into a hard-coded `/usr/share/X11/xkb` in order to find the keyboard configs. This fails in `NixOs` obviously but works on my standalone setup.  The Qt6 package in nixpkgs is in fact already patched at the source level for this purpose but Viber bundles its Qt6 dependencies directly and uses the unpatched version. Perhaps I should remove the Qt6 bundled dependencies and instead use the nixpkg ones.

Relevant issue: https://github.com/NixOS/nixpkgs/issues/226484
