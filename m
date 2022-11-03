From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust: `cargo` and `buildRustCrate` disagree on escaping of `rustc-env` directives (and probably more)
Date: Thu, 03 Nov 2022 04:39:41 +0000
Message-ID: <199298.c1301632773@nixpkgs.nixlore.dev>
In-Reply-To: <199298@nixpkgs.nixlore.dev>
References: <199298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199298#issuecomment-1301632773
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, actually, I was not quite correct! It doesn't run `export SHOULD_BE_THREE_WORDS=first second third`; it runs

```
export SHOULD_BE_THREE_WORDS=first 
export second 
export third
```

I believe tools like shellcheck catch this very common mistake but all the inline bash isn't checked.
