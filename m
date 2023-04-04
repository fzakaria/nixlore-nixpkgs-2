From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copy-tarballs: use all the urls of each file
Date: Tue, 04 Apr 2023 18:53:55 +0000
Message-ID: <223261.r1371590360@nixpkgs.nixlore.dev>
In-Reply-To: <223261@nixpkgs.nixlore.dev>
References: <223261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223261#pullrequestreview-1371590360
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> I can't test this properly as I don't have the keys to S3, so I am hoping somebody else can check that this works as intended.

You can somewhat test this by applying #224690 and setting a `DEBUG` environment variable. Testing with `DEBUG=1 ./copy-tarballs.pl --expr '(import <nixpkgs> {}).texlive.combined.scheme-basic'  | grep texlive` indeed shows both URL's for this resource.

Other changes look good by looking at the diff, but haven't tested.

Reviewed-by: raboof <raboof@users.noreply.github.com>
