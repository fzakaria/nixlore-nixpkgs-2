From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpdecimal: split C++ library into separate output
Date: Sun, 19 Feb 2023 19:27:50 +0000
Message-ID: <216534.c1436071600@nixpkgs.nixlore.dev>
In-Reply-To: <216534@nixpkgs.nixlore.dev>
References: <216534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216534#issuecomment-1436071600
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a question of ux: in the package search, only mpdecimal is listed. 
- if someone wants to package something that depends on the c++ part of mpdecimal, it is very hard to discover that you need to add mpdecimal.cxx to buildInputs. For this reason it would be nice to add an alias
- if some project claims they depend on libmpdecimal++ it would be nice if only adding the alias mentioned above worked without adding mpdecimal (the C part) as well.

(note that only adding the C part finds c++ headers as you noted, but does not link (the library is not there).

Another possibility would be to separate headers into a dev output, and have headers propagate both the C and C++ libs, so linking always works with just mpdecimal.dev for C and C++, but the runtime dependency on c++ does not remain when unused.
