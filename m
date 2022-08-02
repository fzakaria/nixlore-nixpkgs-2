From: "alphapapa" <alphapapa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package-Requires not respected by emacsPackages breaks emacs packages at runtime
Date: Tue, 02 Aug 2022 00:31:17 +0000
Message-ID: <182645.c1201871827@nixpkgs.nixlore.dev>
In-Reply-To: <182645@nixpkgs.nixlore.dev>
References: <182645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182645#issuecomment-1201871827
X-GitHub-Login: alphapapa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I wrote in the issue you mentioned this one in: In Emacs, the Package-Requires header specifies minimum versions that are required, not exact versions. It would be incorrect to forbid later versions from being used, and it would likely introduce unsolvable conflicts between packages.

You quoted me as saying this to a user:

> Upon closer inspection, I see that the two UNSAFE failures are due to the fact that you are using emacs-org-super-agenda@1.1.1-3.a87ca11. org-ql 0.5 explicitly depends on org-super-agenda 1.2, because that version has the necessary support to operate these features safely. That's why I released org-super-agenda 1.2 before releasing org-ql 0.5.

As I wrote, the needed version was 1.2, but that user was using 1.1.  It would be fine if the user were using 1.3-pre, because it's a later version than 1.2.
