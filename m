From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki-bin doesn't pass command-line arguments through to underlying anki binary
Date: Wed, 09 Aug 2023 14:19:36 +0000
Message-ID: <248061.c1671429898@nixpkgs.nixlore.dev>
In-Reply-To: <248061@nixpkgs.nixlore.dev>
References: <248061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248061#issuecomment-1671429898
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... and I shouldn't try to do this when tired.  The line in the wrapper I referenced is actually passing in commandLineArgs passed into the anki-bin expression, not the arguments passed to the script:
```bash
exec ${unpacked}/bin/anki ${ lib.strings.escapeShellArgs commandLineArgs }
```
And sure enough, just adding `"$@"` to the end of that line lets me pass arguments through.  I assume this is just an oversight, and will put up a quick PR to take care of it.
