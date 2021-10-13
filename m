From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] prefetch-yarn-deps, fetchYarnDeps: init
Date: Wed, 13 Oct 2021 10:30:02 +0000
Message-ID: <140701.c942158286@nixpkgs.nixlore.dev>
In-Reply-To: <140701@nixpkgs.nixlore.dev>
References: <140701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140701#issuecomment-942158286
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the lock file changes subtly, you'll get a hash mismatch, telling you nothing about the cause of the problem. Such a change could be caused by anything like a formatter, git crlf handling, editors appending or removing final newlines. As usual with FOD arguments, the error will only appear after some time, or when run by someone else, removing the bad error message from its context.

But this going unnoticed is exactly what we are preventing by comparing the yarn.lock in the FOD with the yarn.lock from the current src. If the yarn.lock is edited (for example a newline is appended), the main derivation will tell you that there is a mismatch and this change will not even make it onto master (or will be directly apparent).

> FYI before this gets merged, I'd also like to review it — at least the element changes, however I don't think I'll get to it before the weekend :)

Of course, we'll wait for your review :)
