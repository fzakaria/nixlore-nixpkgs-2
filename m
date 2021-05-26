From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lean: substitute release commit sha1 (so upstream oleans are compatible with nixpkgs lean)
Date: Wed, 26 May 2021 16:09:14 +0000
Message-ID: <124507.c848904298@nixpkgs.nixlore.dev>
In-Reply-To: <124507@nixpkgs.nixlore.dev>
References: <124507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124507#issuecomment-848904298
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it would be better to set `GIT_SHA1` properly in `CMakeLists.txt` and let cmake substitute that in the two relevant files, in case other uses of `GIT_SHA1` are added in the future. However, that seems harder to do with `substituteInPlace`, and the last use of GIT_SHA1 was added in 2017 so I am not sure the extra generality buys us much.
