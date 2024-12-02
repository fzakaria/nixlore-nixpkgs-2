From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] comicTagger: init at 1.5.0
Date: Mon, 02 Dec 2024 17:09:29 +0000
Message-ID: <194502.c2512189586@nixpkgs.nixlore.dev>
In-Reply-To: <194502@nixpkgs.nixlore.dev>
References: <194502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194502#issuecomment-2512189586
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need:

```
  dontWrapQtApps = true;
  preFixup = ''
    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
  '';
```

It appears that the `wrapQtAppsHook` isn't used properly as part of `buildPythonApplication` or something like that.

Since this PR seems stale, I've opened #361155 to add ComicTagger.
