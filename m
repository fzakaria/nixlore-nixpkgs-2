From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: support meta.broken as a string to explain why it's broken
Date: Fri, 11 Jun 2021 21:02:42 +0000
Message-ID: <109407.c859909472@nixpkgs.nixlore.dev>
In-Reply-To: <109407@nixpkgs.nixlore.dev>
References: <109407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109407#issuecomment-859909472
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm still not sure whether the return value for `broken` should contain the string or stay a boolean.

After searching around the code it does not look like it would immediately break anything if we allowed strings in `meta.broken`. There are a few callers of the attribute in a bunch of packages, and only changing those values in the package definition to strings will throw errors where conditionals expect a boolean. I'm in favor of keeping it consistent and boolean. Dynamic union types confuse me often enough. I'd like to keep them at a minimum, and only if necessary for backwards compatibility hacks.

Other than that - great pull request, looks ready for un-draft-ing to me.
