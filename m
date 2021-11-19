From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ledger: apple-silicon
Date: Fri, 19 Nov 2021 03:12:39 +0000
Message-ID: <142946.c973692332@nixpkgs.nixlore.dev>
In-Reply-To: <142946@nixpkgs.nixlore.dev>
References: <142946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142946#issuecomment-973692332
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've managed to get a nice small reproducer:
>
> ```c++
> #include <boost/variant.hpp>
> 
> int main()
> {
> 	boost::variant<int, bool, std::string > v;
> 	v = "hello";
> 	std::string &s = boost::get<std::string>(v);
> 	return 0;
> }
> ```
>
> This throws a `bad_get` when I don't think it should. However, if I remove `bool` from the `variant` template parameter, the program works as expected.

I think this might be unrelated. At a guess: the presence of the `bool` in the variant causes the initialization from `"hello"` to create a `bool` value, which you can see in `v.type().name()` as `"b"` . If I use `v = std::string{"hello"};` instead, then it works as expected.
