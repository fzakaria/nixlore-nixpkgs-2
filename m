From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: inject xdg-open into wrappers as $PATH suffix
Date: Wed, 24 Aug 2022 12:32:39 +0000
Message-ID: <181171.c1225660720@nixpkgs.nixlore.dev>
In-Reply-To: <181171@nixpkgs.nixlore.dev>
References: <181171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181171#issuecomment-1225660720
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used to have the following in my config:

```nix
nixpkgs.overlays = [(
  self: super: {
    xdg-utils = super.xdg-utils.override { mimiSupport = true; };
  }
)];
```

Unfortunately this resulted in having to build Chromium from source whenever there was a new version so I had to remove it again.

Does this PR mean I can add the overlay again without having to re-compile the world on every update?
