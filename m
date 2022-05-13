From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compactor: fix the build
Date: Fri, 13 May 2022 10:09:10 +0000
Message-ID: <172841.c1125878930@nixpkgs.nixlore.dev>
In-Reply-To: <172841@nixpkgs.nixlore.dev>
References: <172841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172841#issuecomment-1125878930
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already have `catch2` packaged in Nixpkgs. There are some packages that substitute the embedded `catch` library with the one we package, e.g.:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/science/logic/potassco/clingcon.nix#L19-L21

This looks like a better solution, because if we have another update of the GCC breaking something, we will need to just update `catch2` again and this should fix the issues.
