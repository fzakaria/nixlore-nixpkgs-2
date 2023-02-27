From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graph-cli: fix runtime crash, 0.1.18 -> 0.1.19
Date: Mon, 27 Feb 2023 12:03:12 +0000
Message-ID: <218533.c1446207447@nixpkgs.nixlore.dev>
In-Reply-To: <218533@nixpkgs.nixlore.dev>
References: <218533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218533#issuecomment-1446207447
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This method also works and avoids double wrapping:
```nix
dontWrapQtApps = true;

preFixup = ''
    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
'';
```
