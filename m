From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Newly introduced YAML formatter does not allow hexadecimal escapes (or other escapes) in strings
Date: Sun, 06 Sep 2020 21:11:28 +0000
Message-ID: <97310.c687902805@nixpkgs.nixlore.dev>
In-Reply-To: <97310@nixpkgs.nixlore.dev>
References: <97310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97310#issuecomment-687902805
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The real problem is that YAML supports hex escapes while Nix (and JSON) doesn't. So the Nix expression `"\\x0A"` means the literal string `\x0A` and not something else. So if the generator were changed to interpret this as a Hex escape with the suggested `replaceStrings`, you couldn't convert the literal string `\x0A` to YAML anymore.

So if you want to translate alacritty's YAML to the equivalent Nix, you need to insert the bytes themselves into the Nix file. `0x0A` is a newline, so that would be
```nix
{
  theValue = "\n";
}
```

So there's nothing to fix here, but what we could do is add something like `lib.hexByte` to nixpkgs, which could translate `"0a"` to the byte it represents.
