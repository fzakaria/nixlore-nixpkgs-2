From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roundcube: Added new option `maxAttachmentSize` to configure max attachment size
Date: Wed, 08 Jul 2020 09:13:16 +0000
Message-ID: <92329.c655396166@nixpkgs.nixlore.dev>
In-Reply-To: <92329@nixpkgs.nixlore.dev>
References: <92329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92329#issuecomment-655396166
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@asbachb lgtm, however I had to fix the manual build since you can only reference options using `opt-services.roundcube.<roundcube-opt>`.

To avoid this in the future, you can test the manual build like this:
```
$ nix build -L -f nixos/release.nix --arg supportedSystems '[ builtins.currentSystem ]' --builders '' manual
```
(I'd recommend to create a shell-alias for this btw)
