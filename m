From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cc wrapper: fix a minor problem in cc-wrapper
Date: Tue, 31 Jan 2023 03:47:10 +0000
Message-ID: <169327.c1409711315@nixpkgs.nixlore.dev>
In-Reply-To: <169327@nixpkgs.nixlore.dev>
References: <169327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169327#issuecomment-1409711315
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Revert change to `-cxx-isystem`. Because there's a case: If we use gcc and libc++, then `-cxx-isystem` will be passed to gcc, and gcc doesn't support that flag. Thanks for the advice from @NickCao .

Now this PR only make one change:

- When cc-wrapper tests languages, it only tests `-x c++` flag but ignoring the `-xc++` flag (It also ignores `-x*-header`). I add the case.
