From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: merge equal packages using `outPath` attribute
Date: Sat, 13 Jan 2024 18:21:20 +0000
Message-ID: <223064.c1890660805@nixpkgs.nixlore.dev>
In-Reply-To: <223064@nixpkgs.nixlore.dev>
References: <223064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223064#issuecomment-1890660805
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems then that the real solution is to write an actual merging function for packages. Any attribute that's not known could throw an exception. (Unfortunately that's the only reliable way, because if you apply a generic recursive strategy, you might apply it to something where that's unexpected, but it should get the job done, because systemPackages only has one consumer, with bounded behavior.)
