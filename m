From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `https://tarballs.nixos.org/imlib-1.9.15.tar.gz` is 404
Date: Fri, 17 Sep 2021 12:50:57 +0000
Message-ID: <138213.c921771640@nixpkgs.nixlore.dev>
In-Reply-To: <138213@nixpkgs.nixlore.dev>
References: <138213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138213#issuecomment-921771640
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's weird, I don't see this object in the S3 bucket. It seems like this issue is affecting other packages like pdf2xml, mk, keen4, azureus, aefs, xpf.
openjdk which is loading the object from a sub-folder is fine, it's only the top-level ones that are missing.

The bucket doesn't have Bucket Versioning or logging enabled so it's hard for me to find out what happened.

One theory is that those were cached in CloudFront forever, which masked the original issue.
