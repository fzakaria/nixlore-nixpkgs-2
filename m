From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Support XDG-conformant paths for internal Nix files
Date: Tue, 23 Nov 2021 19:21:18 +0000
Message-ID: <146515.c977050349@nixpkgs.nixlore.dev>
In-Reply-To: <146515@nixpkgs.nixlore.dev>
References: <146515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146515#issuecomment-977050349
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pasqui23 I disagree with moving those files to `$XDG_STATE_HOME`. As per the standard (emphasis mine):

> The `$XDG_STATE_HOME` contains state data that should persist between (application) restarts, **but that is not important or portable enough to the user** that it should be stored in `$XDG_DATA_HOME`

The profile, defexpr and channels list are quite important for the user, unlike the examples given (the repl history, for example). Removing any one of them will break the experience in a non-subtle way: things will just stop working.

I would argue that this needs to be a separate PR in nix, which moves `repl-history` to the `XDG_STATE_HOME`.
