From: "jskrzypek" <jskrzypek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools: image builds (post #91084) fail when multiple are run at once
Date: Tue, 10 Nov 2020 18:05:21 +0000
Message-ID: <102494.c724871766@nixpkgs.nixlore.dev>
In-Reply-To: <102494@nixpkgs.nixlore.dev>
References: <102494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102494#issuecomment-724871766
X-GitHub-Login: jskrzypek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's possible that this was resolved by #101403. I can't be 100% certain as we've been unable to reliably reproduce [the originally reported error](https://github.com/NixOS/nixpkgs/issues/102494#issue-734644365) outside of our CI system.

OTOH, we suspect that [the second error @glittershark mentioned](https://github.com/NixOS/nixpkgs/issues/102494#issuecomment-722469355) comes from the current lack of support for non-seekable files in `skopeo copy` (cf.: https://github.com/containers/skopeo/issues/590#issuecomment-670787272).

I'll see if I can find a way to reproduce the first error locally on a version prior to #101403 and report back.
