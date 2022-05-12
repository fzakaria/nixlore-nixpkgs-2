From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeBinaryWrapper: Variable expansion at runtime
Date: Thu, 12 May 2022 13:06:03 +0000
Message-ID: <172583.c1124970216@nixpkgs.nixlore.dev>
In-Reply-To: <172583@nixpkgs.nixlore.dev>
References: <172583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172583#issuecomment-1124970216
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unspecified behaviour (`$@, $*, $#, $?, $-, $$, $!, $0`) in wordexp would likely not cause any errors, but instead cause weird differences in behavior between platforms. Also, only a subset of valid shell syntax is valid wordexp-syntax.

```sh
"$hello|$world;" # valid in a shell string, not allowed in wordexp, because of `|` and `;`
```

I think the only way to properly avoid these problems is to have a custom validator - or to use wordexp itself for validation, which can only be safely done if we disallow command substitution.

But even then, unspecified behavior will not be caught, so we'd need to check this seperately. And we can't just match the string against "$@" either for example, since we'd need to count the number of backslashes in front of the dollar sign to know if it is escaped or not.

I don't think the wordexp input validator would end up being all that complex - and the benefit for portability and resulting ease of use of makeBinaryWrapper could be worth the complexity in my mind.
