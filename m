From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wordpress: add settings option
Date: Mon, 16 Jan 2023 12:27:11 +0000
Message-ID: <210701.c1383982021@nixpkgs.nixlore.dev>
In-Reply-To: <210701@nixpkgs.nixlore.dev>
References: <210701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210701#issuecomment-1383982021
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Which translates to 1 or 0 too and works for me as well :)

From my quick testing toString will provide an empty string for `toString false`:

```
➜  ~ nix eval --expr "toString false"
""
➜  ~ nix eval --expr "toString true" 
"1"
```

But I think `lib.boolToString` could also work since `true` and `false` are valid in the PHP context (_cough_ python _cough_)
