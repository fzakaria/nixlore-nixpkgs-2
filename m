From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixopsUnstable` fails to build due to `libvirt` error
Date: Sun, 26 Feb 2023 16:58:02 +0000
Message-ID: <214280.c1445408523@nixpkgs.nixlore.dev>
In-Reply-To: <214280@nixpkgs.nixlore.dev>
References: <214280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214280#issuecomment-1445408523
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oddly, the identifier from the error, `virDomainFDAssociate`, is listed in the changelog for libvirt 9.0.0, not 8.10, but downgrading to 8.0 makes things worse, adding errors for two more identifiers. This suggests that something, probably the native `libvirt` library, has been updated, and is somehow demanding these features to be present in the python binding. I don't think that is right, but it seems that upgrading libvirt-python to 9.0 fixes the problem.
