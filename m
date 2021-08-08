From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: 5.1.1 -> 5.4.2
Date: Sun, 08 Aug 2021 12:59:52 +0000
Message-ID: <132325.c894794083@nixpkgs.nixlore.dev>
In-Reply-To: <132325@nixpkgs.nixlore.dev>
References: <132325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132325#issuecomment-894794083
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have `$CC` set as part of your shell environment by any chance? I was able to reproduce your issue by setting `$CC` to GCC. Apparently Swift will use that environment variable to assume you wanna use another version of Clang (but it does not support GCC). Unset that environment variable and give it a go.
