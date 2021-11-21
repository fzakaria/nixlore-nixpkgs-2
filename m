From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sc3-plugins: init at 3.11.1
Date: Sun, 21 Nov 2021 18:45:20 +0000
Message-ID: <142626.c974871651@nixpkgs.nixlore.dev>
In-Reply-To: <142626@nixpkgs.nixlore.dev>
References: <142626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142626#issuecomment-974871651
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there! I've actually had a package of sc3-plugins for a while that I've been using in https://github.com/lilyinstarlight/foosteros since newer versions of Sonic Pi require it.

One thing in particular I noticed was that SuperCollider will not load those plugins by default (and Sonic Pi therefore won't use them) since they are not in the SuperCollider directory in the Nix store, so I actually made a patch for SuperCollider to allow a plugin system to work like this which makes a derivation that automatically loads the plugins:
```nix
with pkgs;

supercollider.override {
  plugins = with supercolliderPlugins; [ sc3-plugins ];
}
```

I just pushed the changes I had locally (that I'd been sitting on for a while) so you can see what I did: https://github.com/NixOS/nixpkgs/compare/master...lilyinstarlight:feature/supercollider-plugins

Do the plugins automatically load for you without making such a change?

If not, would you be interested in adding changes to this PR that allow the plugins to be automatically loaded for programs such as Sonic Pi?
