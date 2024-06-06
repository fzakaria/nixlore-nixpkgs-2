From: "NiklasGollenstede" <NiklasGollenstede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchpatch2` allows lengths of commit hashes to change
Date: Thu, 06 Jun 2024 08:26:54 +0000
Message-ID: <257446.c2151702237@nixpkgs.nixlore.dev>
In-Reply-To: <257446@nixpkgs.nixlore.dev>
References: <257446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257446#issuecomment-2151702237
X-GitHub-Login: NiklasGollenstede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that probably works as well.
I'd be inclined to have the fetcher do both, add the URL parameter (pre-fetch) and filter the lines.
That way, for the output hah to change, it would take GitHub changing that aspect of the patch generation (e.g. doing that undocumented flag) _and_ us missing something in the filter.
