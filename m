From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.fileset`: Representation for empty file sets without a base path
Date: Tue, 26 Sep 2023 00:50:55 +0000
Message-ID: <257351.c1734668242@nixpkgs.nixlore.dev>
In-Reply-To: <257351@nixpkgs.nixlore.dev>
References: <257351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257351#issuecomment-1734668242
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure about the approach here. I understand that having a value to represent `unions []` would be nice to have, but the special case clutters the code quite a bit, moving it past the sweet spot of readability, and that particular edge case seems really not that important. Also I don't see why `intersect /foo /bar` can't return `{ base = /; tree = null; }`. The overall change is therefore of questionable utility to me.
