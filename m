From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `disabledModules` usage can cause NixOS manual build failures in combination with `documentation.nixos.includeAllModules`
Date: Thu, 11 Jun 2020 21:09:33 +0000
Message-ID: <90124.c642929346@nixpkgs.nixlore.dev>
In-Reply-To: <90124@nixpkgs.nixlore.dev>
References: <90124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90124#issuecomment-642929346
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, so this happens because: By including all modules for the manual, you're also including the `configuration.nix` where you have the `disabledModules`, which means it won't be available for the manual build.

I think the best solution would be to provide an option for toggling validity checks, enabled by default.
