From: "brokenpylons" <brokenpylons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```flutter build ios``` fails
Date: Thu, 11 Apr 2024 14:05:28 +0000
Message-ID: <243448.c2049773079@nixpkgs.nixlore.dev>
In-Reply-To: <243448@nixpkgs.nixlore.dev>
References: <243448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243448#issuecomment-2049773079
X-GitHub-Login: brokenpylons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I ended up doing is:

- I use the official tarballs (which are added to the store as an archive to preserve permissions), and I have a script which unpacks the tarball to the root of the repository (similar to [flutter_wrapper](https://github.com/passsy/flutter_wrapper)).
- I then add the flutter executable to the path in the development shell
- On NixOS systems I use a FHS environment
- In derivations, I always first unpack the tarball and then build the artifacts either using a FHS environment or __noChroot depending on the system.

So far this approach just worked. Trying to do it properly is such an uphill battle, it's probably not worth it. Flutter wasn't really designed to be packaged.
