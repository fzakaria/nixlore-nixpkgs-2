From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: fix index out of bounds reading RPATH
Date: Tue, 16 Aug 2022 06:59:18 +0000
Message-ID: <186889.c1216225907@nixpkgs.nixlore.dev>
In-Reply-To: <186889@nixpkgs.nixlore.dev>
References: <186889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186889#issuecomment-1216225907
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Semi-related: how did you generate this patch? Did you cherry-pick, and then git format-patch (while removing the cherry-pick description)? Although I don't think you ran that exact command since that would change the date and such.

I ran `git cherry-pick` then `git show > ...` (which content-wise is the same as `git format-patch`, only difference is the latter is to be sent as an email).  Cherry-picking does not add anything to the message nor change the authorship date, and the commit date is not showed in a patch, because, well it's not a commit.

> Since this patch references a commit that only exists on your local branch, perhaps it would be best to do something like a plain `git diff`?

The original commit message is informative, but I don't have a strong opinion.

> I think changing the commit in the patch might be a bad idea, since the original author didn't write that diff... not sure.

It's still the same additions and deletions, git is just not smart enough to locate the right place to apply the changes.  Traditionally, it is common for maintainers (committers) to perform minor changes upon application instead of another round trip (the GitHub PR UX is different because here GitHub is the committer).
