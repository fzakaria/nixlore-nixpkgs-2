From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: src cleanup
Date: Sun, 01 Nov 2020 22:18:35 +0000
Message-ID: <102396.c720160587@nixpkgs.nixlore.dev>
In-Reply-To: <102396@nixpkgs.nixlore.dev>
References: <102396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102396#issuecomment-720160587
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

doing something like:
```
rev = "refs/tags/v${version}"; into rev = "v${version}";
```
is tricky, as a repository could both have a branch, and a tag with the same name. I would move those changes to a different PR.

The other changes (e.g. `repo = "${pname}"; with repo = pname;`) are not very controversial
