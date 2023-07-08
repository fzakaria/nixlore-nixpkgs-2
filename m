From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] groff: 1.22.4 -> 1.23.0
Date: Sat, 08 Jul 2023 10:11:03 +0000
Message-ID: <241870.c1627049925@nixpkgs.nixlore.dev>
In-Reply-To: <241870@nixpkgs.nixlore.dev>
References: <241870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241870#issuecomment-1627049925
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for testing this PR in a clean `staging`, @trofi, and confirming that the man-db errors stem from the changes proposed here.

I raised this issue on the groff mailing list and the helpful folks noticed that NixOS disables groff colors by default by outputting `sgr 0` in [`site.tmac`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/text/groff/site.tmac#L12:L16). With groff 1.23 this is no longer possible.

From this I see several paths forward:

* Avoid shutting off SGR by default. The version of `less` that ships with NixOS should support it. Yet this may have undesired effects for NixOS users as the current preference is no colors.
* Maintain grotty's legacy output format without SGR and OSC emitted by ensuring that `grotty` is called with the `-c`, for example by setting `MANROFFOPT` to include `-c` or set the `GROFF_NO_SGR` environment variable to any value.


Another recommendation from the groff mailing list was to ensure hyperlinks are enabled for terminals by having `.nr U 1` in `man.local`.

(For details see [this mail thread](https://lists.gnu.org/archive/html/groff/2023-07/msg00057.html))

Before making more changes to this PR I'd like to be sure that the general direction is right for NixOS, i.e. enable SGR or maintain legacy output format (see above).

* What are the reasons that SGR is shut off in NixOS?
* What are the implications of enabling SGR for the system and its users?
