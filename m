From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: postfix: refactored tls certificate configuration
Date: Sun, 07 Jun 2020 11:25:27 +0000
Message-ID: <89178.c640202215@nixpkgs.nixlore.dev>
In-Reply-To: <89178@nixpkgs.nixlore.dev>
References: <89178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89178#issuecomment-640202215
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I guess the base question should be if NixOS should enable a configuration by default which
a) Might have less use cases than causing trouble
b) Is against the suggestions of postfix itself

I agree that we should push server to use encryption. But I don't think providing client certificates would improve the situation since I don't see someone enabling client certificates, but not enabling server certificates.

Maybe another option would be to split up that PR into another PR which only change `clientTlsCAFile` and `smtp{,d}_tls_security_level` and wait for additional feedback on the question if we should configure client certificates by default.
