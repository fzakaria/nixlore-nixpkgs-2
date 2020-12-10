From: "bjpbakker" <bjpbakker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft: fix JAVA_HOME
Date: Thu, 10 Dec 2020 08:12:02 +0000
Message-ID: <106065.c742357109@nixpkgs.nixlore.dev>
In-Reply-To: <106065@nixpkgs.nixlore.dev>
References: <106065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106065#issuecomment-742357109
X-GitHub-Login: bjpbakker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also can't reproduce this issue, with a clean $HOME (no .minecraft) and no java on the system. And I confirm that it runs for me without JAVA_HOME set.

Been doing some more investigation on this. Normally I run minecraft in a sandbox (with `firejail`), and it turns out it's due to firejail restrictions that the launcher cannot use java from the path. It does some weird logic for finding a java install (rather than just running `java`) and that is blocked by `firejail`.

Sorry for not testing it unsandboxed before, I could have figured this out earlier.

> So while I agree that your fix is valid, it would be nice to understand why only you seem to require it.

Agreed. For purity the patch makes sense. As a bonus for me it runs in a sandbox with this patch too :)

Again sorry for not realizing this earlier on. Thank you all for helping trace this in the end.
