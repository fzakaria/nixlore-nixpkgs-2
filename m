From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove stdenv where not needed
Date: Mon, 25 Jan 2021 11:55:07 +0000
Message-ID: <110687.c766764613@nixpkgs.nixlore.dev>
In-Reply-To: <110687@nixpkgs.nixlore.dev>
References: <110687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110687#issuecomment-766764613
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I appreciate the effort but I am affraid that we break plugins again

It seems unlikely to break plugins this time because the change is being performed on files with only one occurrence of `stdenv` (which cannot be a free variable). For breakage to happen like it did in `stdenv.lib` -> `lib` we need to have at least 2 occurrences, one in the input params and the rest in the body.
