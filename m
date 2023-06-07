From: "garaiza-93" <garaiza-93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steamtinkerlaunch: Missing `xxd` dependency and write protections
Date: Wed, 07 Jun 2023 15:55:49 +0000
Message-ID: <226086.c1581110754@nixpkgs.nixlore.dev>
In-Reply-To: <226086@nixpkgs.nixlore.dev>
References: <226086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226086#issuecomment-1581110754
X-GitHub-Login: garaiza-93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sonic2kk/steamtinkerlaunch/issues/822#issuecomment-1581106135
> All available lang files are in the Nix store, so they are read-only. Then, when lang files are copied to the user's config directory, they keep those same read-only permissions!

I think I may have an idea, but how to patch that I don't really know. Maybe we can use something like `substituteInPlace` on `steamtinkerlaunch` to add write permissions to the files copied to the user's config directory?
