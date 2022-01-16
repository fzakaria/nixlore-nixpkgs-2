From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome: switch to makeScopeWithSplicing
Date: Sun, 16 Jan 2022 07:54:18 +0000
Message-ID: <154751.c1013828409@nixpkgs.nixlore.dev>
In-Reply-To: <154751@nixpkgs.nixlore.dev>
References: <154751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154751#issuecomment-1013828409
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that the `throw`ing attributes shadow attributes from `pkgs`, which are used by other packages in the scope.

We are intentionally moving them outside the scope to avoid the shadowing while leaving them accessible as attributes under `gnome`. But that will fail when the attributes are actually pulled through `pkgs*.gnome` since those include the `throw`ers.
