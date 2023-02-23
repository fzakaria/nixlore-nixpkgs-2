From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mandoc: change OSNAME to Nixpkgs to match groff
Date: Thu, 23 Feb 2023 15:21:06 +0000
Message-ID: <217705.c1441968827@nixpkgs.nixlore.dev>
In-Reply-To: <217705@nixpkgs.nixlore.dev>
References: <217705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217705#issuecomment-1441968827
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann not sure about that to be honest, having these variants would introduce a rendering discrepancy depending on how mandoc/groff are installed (seeing how `nix{ ,-}shell` takes priority over `systemPackages`). we'd rather have everything consistent independent of how the renderer was installed. using a special package specifically for rendering html pages to be published online sounds reasonable though.

the only thing we really want to *not* change at this point is configuration.nix.5 due to its specificity, everything else as you've mentioned can really run and be useful anywhere.
