From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell packages with separate bin outputs fail due to a reference cycle on aarch64-darwin
Date: Sun, 09 Jan 2022 16:45:59 +0000
Message-ID: <140774.c1008333827@nixpkgs.nixlore.dev>
In-Reply-To: <140774@nixpkgs.nixlore.dev>
References: <140774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140774#issuecomment-1008333827
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed that approach seems the most sensible going forward, however that would be a breaking change for most current packages, right?  

What's the best approach to solve this particular issue?  I think we've got two options: 
 * Disable separate build outputs on aarch64-darwin for the time being
 * Look at eliminating the paths symbols and set them via environment variables (I have a patch that's nearly there for this).
