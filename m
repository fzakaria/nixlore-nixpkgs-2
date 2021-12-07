From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Tue, 07 Dec 2021 18:49:45 +0000
Message-ID: <104457.c988182511@nixpkgs.nixlore.dev>
In-Reply-To: <104457@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#issuecomment-988182511
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this PR, `public-inbox` fails to build, this definitely needs to be fixed first.

I'm suspecting you have some impure local overrides/config that changes the behavior. You can enforce purity with
```
nix-build -A public-inbox --arg config '{}' --arg overlays '[]'
```

If this does reproduce the failure, then you should have a fix for the problem in a file referenced in
https://github.com/NixOS/nixpkgs/blob/8eb814e964bb89e7f996258803626d5d1aa54726/pkgs/top-level/impure.nix#L28-L30 or https://github.com/NixOS/nixpkgs/blob/8eb814e964bb89e7f996258803626d5d1aa54726/pkgs/top-level/impure.nix#L42-L44
