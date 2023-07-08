From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/direnv: init
Date: Sat, 08 Jul 2023 01:48:35 +0000
Message-ID: <241528.c1626426896@nixpkgs.nixlore.dev>
In-Reply-To: <241528@nixpkgs.nixlore.dev>
References: <241528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241528#issuecomment-1626426896
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally figured out why fish wasn't working with my conditional loading idea: `direnv` has a `.fish` file in it's `$out` which is automatically sourcing `direnv`,
I don't know whether this should be a change to the package itself it doesn't seem correct that it's automatically sourcing itself when installed --but only in fish

 so I added a `loadInNixShell` option 
 It's slightly sketchy as it's just `grep`ing $PATH to detect `nix shell `
 `nix develop` and `nix-shell` both set an env var so they're easy to detect but it should work the majority of the time and It's not active by default

I also added options to disable  and set the package of `nix-direnv` as drupol suggested
