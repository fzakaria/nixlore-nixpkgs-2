From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: installer iso not booting on some cpus due to glibc bug
Date: Tue, 06 Dec 2022 11:23:58 +0000
Message-ID: <204721.c1339176766@nixpkgs.nixlore.dev>
In-Reply-To: <204721@nixpkgs.nixlore.dev>
References: <204721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204721#issuecomment-1339176766
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A temporary fix without rebuilds would be via `system.replaceRuntimeDependencies`, I suppose.  EDIT: or 22.05 release in the meantime, as I expect it shouldn't be affected and it's still supported for a few weeks.

Real fix (taking more time, `staging` etc.): most likely update glibc to latest 2.35.x and somehow resolve the `.twisted` regression (and possibly others), and then backport to 22.11 as well.
