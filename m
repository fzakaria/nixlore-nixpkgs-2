From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Add xdg-utils/bin to PATH
Date: Fri, 25 Feb 2022 18:54:03 +0000
Message-ID: <160462.c1051109837@nixpkgs.nixlore.dev>
In-Reply-To: <160462@nixpkgs.nixlore.dev>
References: <160462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160462#issuecomment-1051109837
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think if an application expects xdg-open to be there and to execute successfully then we should make that happen. But we should also do our best to make the implementation of xdg-open overridable in the runtime environment because the application probably doesn't depend on any specific behavior from xdg-open, which would otherwise make it a leaky abstraction.

In a better world we could have a stub xdg-open that only warns the user that they don't have an xdg-open installed in $PATH, but I don't think we could do that without creating something more complicated than xdg-open already is.
