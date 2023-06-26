From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hardening flags: enable `fortify3` by default
Date: Mon, 26 Jun 2023 02:17:53 +0000
Message-ID: <224822.c1606439637@nixpkgs.nixlore.dev>
In-Reply-To: <224822@nixpkgs.nixlore.dev>
References: <224822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224822#issuecomment-1606439637
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some links to information/discussion about this:

* https://developers.redhat.com/articles/2023/02/06/how-improve-application-security-using-fortifysource3
* https://fedoraproject.org/wiki/Changes/Add_FORTIFY_SOURCE%3D3_to_distribution_build_flags
* https://pagure.io/fesco/issue/2917

Since performance came up on Matrix: per the above links, there is no measured impact on the SPEC2000/SPEC2017 benchmarks (in fact a slight improvement in parts of the former), and the average binary size change is ~0.00%. Any performance impacts would be edge-cases where the compiler cannot hoist/optimize away the checks inside a tight loop. Since this is on track for wide adoption (accepted by Fedora, [already enabled for OpenSUSE ALP](https://en.opensuse.org/index.php?title=openSUSE:Security_Features&oldid=171574#Compiler_and_Toolchain) and [for Gentoo's hardened profile](https://bugs.gentoo.org/876893), not sure about Debian/Ubuntu) I think any such relevant edge-cases will be found regardless of what we do; I believe the benefits are clearly worth the extremely minimal cost.
