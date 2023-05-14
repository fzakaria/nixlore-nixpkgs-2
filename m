From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pahole: patch to force single-threaded mode if reproducibility is desired
Date: Sun, 14 May 2023 03:50:19 +0000
Message-ID: <231768.c1546799944@nixpkgs.nixlore.dev>
In-Reply-To: <231768@nixpkgs.nixlore.dev>
References: <231768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231768#issuecomment-1546799944
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess it makes sense -- have you brought it up with upstream? I'm sure the merge process could be made reproducible if they tried.

I think it could be but it would not be trivial from what I can tell -- the threads just grab DWARF info from the input in an uncoordinated fashion, so you'd need some major refactoring to split up the input in a consistent way, or to sort the output while merging.

I've not communicated with upstream at all at this point.
