From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] texlive: add licensing information
Date: Tue, 20 Jun 2023 08:14:47 +0000
Message-ID: <238456.c1598323664@nixpkgs.nixlore.dev>
In-Reply-To: <238456@nixpkgs.nixlore.dev>
References: <238456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238456#issuecomment-1598323664
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I reverted the texlive.combine change, at least for now. Big jobsets were unable to evaluate on Hydra, crashing with over 40k C++ frames on the stack. The computation was probably way too expensive.

Ah, so that's why I was getting segfaults yesterday (on Darwin). @apfelkuchen6 you need to cut down the recursion – maybe with `foldl'`, or at worst `genericClosure`.
