From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] buildRustPackage: support custom targets
Date: Thu, 20 Aug 2020 13:50:48 +0000
Message-ID: <95542.c677676578@nixpkgs.nixlore.dev>
In-Reply-To: <95542@nixpkgs.nixlore.dev>
References: <95542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95542#issuecomment-677676578
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah! Do something like
```nix
import <nixpkgs> {
  crossSystem = {
    config = "x86_64-unknown-none-none"; # something like this
    platform.rustc = {
      name = "bare-metal-for-redox-or-whatever-you-want-to-call-it";
      ...jsonContents...
    };
  };
  overlays = [ ... ];
}
```
If the redox platform is stable, you can put it in `lib/systems/platforms.nix`. Basically that file is a grab-bag of stuff awaiting to be better organized, so I donn't really care if niche things are in there.
