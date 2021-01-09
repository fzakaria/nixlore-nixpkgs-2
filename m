From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BUG: Linking issue in qrupdate, used by octave, on darwin
Date: Sat, 09 Jan 2021 13:35:02 +0000
Message-ID: <107747.c757195166@nixpkgs.nixlore.dev>
In-Reply-To: <107747@nixpkgs.nixlore.dev>
References: <107747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107747#issuecomment-757195166
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay I cant actually tell if this was applied, but it re-build everything so I am assuming. The problem still persists. Do I not need to change the lib path during build?

I too think you got that override applied. IIRC you can verify this by looking at the `buildInputs` key of:

```sh
nix show-derivation -f nixpkgs octave
```

Another option would be to use a nixpkgs clone and remove that dep from the expression, and build it with: `nix-build -A octave`.
