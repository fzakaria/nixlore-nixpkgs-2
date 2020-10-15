From: "dnr" <dnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam_mount: add pamMount attribute to users
Date: Thu, 15 Oct 2020 19:14:46 +0000
Message-ID: <100554.c709537034@nixpkgs.nixlore.dev>
In-Reply-To: <100554@nixpkgs.nixlore.dev>
References: <100554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100554#issuecomment-709537034
X-GitHub-Login: dnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, there's no real change here at the PAM level, and the PAM module this affects is not part of the standard set. This module (and the changes to PAM config files themselves) is enabled under exactly the same conditions as before (i.e. `security.pam.mount.enable = true`). It's just a more flexible way of passing parameters to it. But feel free to nitpick, this is my first change to NixOS.

I was wondering about making that more implicit: for example, automatically turning on `security.pam.mount.enable` when any user has a `pamMount` or `cryptHomeLuks` attribute. Is that the sort of thing that is considered a good idea in NixOS or is better to be explicit?
