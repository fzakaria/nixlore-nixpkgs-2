From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maintainers: please don't push directly to master/release branches
Date: Wed, 27 Oct 2021 14:05:47 +0000
Message-ID: <118661.c952965956@nixpkgs.nixlore.dev>
In-Reply-To: <118661@nixpkgs.nixlore.dev>
References: <118661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118661#issuecomment-952965956
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Pushing a merge commit is still a direct push to master and not a false positive

Actually, in the current implementation this statement is false. Merge commits for PRs _are_ a special case the action considers, and when Github is having a nap before a proper commit status update, it is considered a false positive (but maybe not worth doing anything about).

(The message you are answering to is a reply to my implausible scenario of direct-pushing GitHub-signed merge commit that would _still_ be a false positive under the current filter, but raise less questions about _regressions_ because Github not setting the PR merge flag on time is a well-known issue)
