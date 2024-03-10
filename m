From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Sun, 10 Mar 2024 16:21:45 +0000
Message-ID: <248547.c1987284420@nixpkgs.nixlore.dev>
In-Reply-To: <248547@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-1987284420
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this is just a slightly misleading wording. The comment specifically enumerates various impurely-linked drivers, so I presume that is what was meant by "system libraries"

Oh right I see, so specifically about the opengl stuff.
Understood and agreed :) 

> for an unmodified Non-Nixpkgs-built binary running on NixOS without the use of patchelf

Assuming that it has stuff in DT_RUNPATH we don't want to override?
Because otherwise you should be good to go with LD_LIBRARY_PATH I think.

> Generally, a policy like that discourages incremental changes

I disagree here: glibc is a mission-critical package, so I think it's appropriate to be extra-careful.
