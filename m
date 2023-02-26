From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to create an output "var"
Date: Sun, 26 Feb 2023 09:22:54 +0000
Message-ID: <218011.c1445307143@nixpkgs.nixlore.dev>
In-Reply-To: <218011@nixpkgs.nixlore.dev>
References: <218011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218011#issuecomment-1445307143
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix in #218407. Might take a while to land, so you might want to fake it in the meanwhile. You could try this workaround:

```nix
mkDerivation (finalAttrs: {
  # ...

  outputs = [ "out" "store" "varcontent" ];

  # workaround for https://github.com/NixOS/nixpkgs/issues/218011
  passthru.var = finalAttrs.finalPackage.varcontent;
})
```

I'm surprised that an immutable `var` directory would be useful. Is it really useful or could it be thrown away instead? Just wondering.
