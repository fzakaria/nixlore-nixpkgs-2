From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-multiple-choice: make /nonexistent the default lib dir (fix #214724)
Date: Wed, 15 Feb 2023 15:30:39 +0000
Message-ID: <214934.c1431552901@nixpkgs.nixlore.dev>
In-Reply-To: <214934@nixpkgs.nixlore.dev>
References: <214934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214934#issuecomment-1431552901
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR broke `auto-multiple-choice` for me. With it, I see this error:
```
$ auto-multiple-choice 
Unknown action gui at /nix/store/5yaxy0p0ycdnswcn5gil0hlxmgkmniib-auto-multiple-choice-1.5.2/bin/.auto-multiple-choice-wrapped line 88.
```
This is the same error reported in #214724 and this PR was supposed to fix it. I have AMC installed on NixOS via home manager and I don't have `/lib` on my system.

Reverting a8e609a399c475b893187c6cb105520463116272 makes AMC work as before. 

cc @rgrunbla
