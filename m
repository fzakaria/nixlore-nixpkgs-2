From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add listFilesRecursive function to filesystem
Date: Wed, 21 Oct 2020 14:53:13 +0000
Message-ID: <101096.c713635358@nixpkgs.nixlore.dev>
In-Reply-To: <101096@nixpkgs.nixlore.dev>
References: <101096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101096#issuecomment-713635358
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if filtering is needed, because the expensive part of `builtins.path` that requires filtering is the store importing. This function however only lists files (like `find`), which isn't very expensive, even for TB big directories.

And the result can still be filtered with just the list `filter`
