From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: $SOURCE_DATE_EPOCH is always 1 if `src=` points to a local directory
Date: Wed, 10 Feb 2021 20:51:07 +0000
Message-ID: <112595.c777026876@nixpkgs.nixlore.dev>
In-Reply-To: <112595@nixpkgs.nixlore.dev>
References: <112595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112595#issuecomment-777026876
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `fetchurl` creates a "flat" fixed-hash store path with a single file, and the dates are recovered from the data in that file by tar/unzip during the `unpackPhase`. The `fetchgit` creates a "recursive" fixed-hash store path (aka a directory) and the metadata for its files is stripped from the filesystem, so it is already gone by the time when the SOURCE_DATE_EPOCH logic kicks in.

Exactly!
That is the two cases I am trying to describe.

Do we need both (metadata-preserving and metadata-erasing) ways to work with the sources?
