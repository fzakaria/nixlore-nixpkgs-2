From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ledger: apple-silicon
Date: Thu, 18 Nov 2021 19:48:26 +0000
Message-ID: <142946.c973204879@nixpkgs.nixlore.dev>
In-Reply-To: <142946@nixpkgs.nixlore.dev>
References: <142946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142946#issuecomment-973204879
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've managed to get a nice small reproducer:
```c++
#include <boost/variant.hpp>

int main()
{
	boost::variant<int, bool, std::string > v;
	v = "hello";
	std::string &s = boost::get<std::string>(v);
	return 0;
}
```
This throws a `bad_get` when I don't think it should.  However, if I remove `bool` from the `variant` template parameter, the program works as expected.  Looks like the issue is having a `variant` with more than two types.  Can you confirm that's the case on your end @thefloweringash ?
