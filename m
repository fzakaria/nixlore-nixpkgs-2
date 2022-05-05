From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild with remote target fails due to lack of valid signature
Date: Thu, 05 May 2022 19:26:56 +0000
Message-ID: <159082.c1118968571@nixpkgs.nixlore.dev>
In-Reply-To: <159082@nixpkgs.nixlore.dev>
References: <159082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159082#issuecomment-1118968571
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While setting up `deploy-rs` I encountered the same issue again. Turns out, one has to add the user to `nix.trustedUsers` on the remote, e.g.:
```nix
{ nix.trustedUsers = [ "@wheel" ]; } # or specific user
```
