From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/krb5: cleanup, fix and RFC42-ify
Date: Thu, 07 Dec 2023 04:49:30 +0000
Message-ID: <243169.c1844385171@nixpkgs.nixlore.dev>
In-Reply-To: <243169@nixpkgs.nixlore.dev>
References: <243169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243169#issuecomment-1844385171
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@2xsaiko I wrote earlier that moving the format generation to it's own file wasn't really necessary for this PR, but after having looked deeper into the manpages, I think we should do it anyway.

I have made a bunch of changes in https://github.com/h7x4/nixpkgs/commit/88ebceb9f6054b236ec20e9079817ef2950adb5f ([patch](https://github.com/h7x4/nixpkgs/commit/88ebceb9f6054b236ec20e9079817ef2950adb5f.patch)), some of which should probably be rebased into the existing commits. Feel free to leave comments on the commit if you're wondering about something.

I've removed `extraConfig` as well, but it's removal is not mutually exclusive with the other changes if you still want to keep it due to the reasons you listed earlier. I just don't want to have to do breaking changes to the options in a later commit to add support for modules and includes, since we're already doing breaking changes here. That being said, I'm pretty confident that this covers all features in both the MIT and Heimdal implementations, and that the format won't be changing anytime soon considering how old and stable these programs are.

Hope you don't mind

To run tests:
- `nix-build -A nixosTests.kerberos.mit`
- `nix-build -A nixosTests.kerberos.heimdal` (nvm, broken due to some outdated crypto defaults)
- `nix-build -A nixosTests.krb5.example-config`
