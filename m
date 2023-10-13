From: "MatthewCash" <MatthewCash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/user-groups: fix environment.profiles using parameter expansion
Date: Fri, 13 Oct 2023 02:07:24 +0000
Message-ID: <260764.c1760657402@nixpkgs.nixlore.dev>
In-Reply-To: <260764@nixpkgs.nixlore.dev>
References: <260764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260764#issuecomment-1760657402
X-GitHub-Login: MatthewCash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> adding `XDG_STATE_HOME` here would fix it assuming `XDG_STATE_HOME` is set
> 
> https://github.com/NixOS/nixpkgs/blob/3db1fb78e0766f7e037040c9dad27acb8dc8747c/nixos/modules/config/system-environment.nix#L75

The "@" is only for PAM_ITEMs, replacing it with `${XDG_STATE_HOME}` would work AFAIK. It might be worthwhile to replace all `$VAR` with `${VAR}`. Either way I don't think `XDG_STATE_HOME` is set by the time PAM processes environment variables, even if it is, it would likely resolve to `$USER/.local/state`, which would contain `$USER`, which is not in the PAM env var format.
