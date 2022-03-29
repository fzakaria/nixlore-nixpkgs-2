From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninja: pipe ninja output through cat in hooks
Date: Tue, 29 Mar 2022 20:58:53 +0000
Message-ID: <149810.c1082367125@nixpkgs.nixlore.dev>
In-Reply-To: <149810@nixpkgs.nixlore.dev>
References: <149810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149810#issuecomment-1082367125
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> stdenv does set -o pipefail so this won't affect builds within nix itself

That would explain why I did not see this failing in normal package builds, thanks.

> only in nix-shell. and that's not even limited to ninja.

It is a bit unfortunate, but understandable that `pipefail` is not set in `nix-shell` because this means that it can sometimes be surprising if you rely on the exitcode of any phase.

But ok, then this does not effect this code after all. Thank you for the investigation.
