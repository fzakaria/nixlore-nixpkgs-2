From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyqt5: fix build for aarch64-darwin
Date: Mon, 15 Aug 2022 05:32:54 +0000
Message-ID: <186612.c1214635456@nixpkgs.nixlore.dev>
In-Reply-To: <186612@nixpkgs.nixlore.dev>
References: <186612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186612#issuecomment-1214635456
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue with `QtCoremod.sip:23: syntax error` you are seeing is because PyQt5 is no longer compatible with SIP 4. You can patch PyQt to avoid this issue but really the overlay should stop supplying SIP 4. I recently submitted a patch to QGIS to fix the same issue: https://github.com/NixOS/nixpkgs/pull/185496

The mail I submitted is here: https://www.riverbankcomputing.com/pipermail/pyqt/2022-August/044848.html

Maybe just say `# this patch is due to a bug in SIP and can be removed once SIP is upgraded`
