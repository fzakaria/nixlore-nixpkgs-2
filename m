From: "RasmusRendal" <RasmusRendal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: Build cmake packages directly from nix store
Date: Thu, 09 Jun 2022 18:19:03 +0000
Message-ID: <177036.c1151450638@nixpkgs.nixlore.dev>
In-Reply-To: <177036@nixpkgs.nixlore.dev>
References: <177036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177036#issuecomment-1151450638
X-GitHub-Login: RasmusRendal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> All paths in the derivation are assumed to be dependencies. A scan is done over the binary to figure out dependencies.
> 
> To really make this work, you might have to add a new output called source or something like that.

I don't think making a source output makes sense, since it is already an input to the derivation. Maybe the way we make the garbage collector able to delete the sources is to only build directly from the source directory when building with the `keepDebugInfo` stdenv adapter, and otherwise to fall back on the old behaviour of using `/build`, to keep out any extraneous references to the nix store.
