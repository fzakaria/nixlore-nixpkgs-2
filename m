From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildNpmPackage: support makeWrapperArgs
Date: Fri, 06 Oct 2023 12:45:17 +0000
Message-ID: <258384.c1750608195@nixpkgs.nixlore.dev>
In-Reply-To: <258384@nixpkgs.nixlore.dev>
References: <258384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258384#issuecomment-1750608195
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, I tested what I pushed with:

```nix
makeWrapperArgs = "--prefix PATH : ...";
makeWrapperArgs = [
  "--prefix" "PATH" : "..."
];
preInstall = ''
  makeWrapperArgs+=(
    --prefix PATH : ...
  )
'';
```

And everything produced the same result.
