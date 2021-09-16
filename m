From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: introduce `forEachAttr` = flip mapAttrs
Date: Thu, 16 Sep 2021 17:51:15 +0000
Message-ID: <138012.c921108588@nixpkgs.nixlore.dev>
In-Reply-To: <138012@nixpkgs.nixlore.dev>
References: <138012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138012#issuecomment-921108588
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm undecided.
 - It's either this or a pipe operator `{ a = true; b = false; } | mapAttrs (k: v: f k (!v))`
 - Most attrset functions end in `Attrs`, plural, despite the passed function operating on one attr at a time. `filterAttrs`, etc.
 - Haskell has `for` instead of `forEach`. `forAttrs { } (k: v: foo)`. This satisfies the previous item and is still grammatically sensible.
 - `flip mapAttrs { } f` was always an option, but apparently not appealing enough
 - In open source we all work `forEachAttr` (compulsory dad joke)
