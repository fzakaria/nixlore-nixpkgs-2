From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: make services with DynamicUser depend on nscd
Date: Sun, 29 Nov 2020 22:11:19 +0000
Message-ID: <105354.c735466011@nixpkgs.nixlore.dev>
In-Reply-To: <105354@nixpkgs.nixlore.dev>
References: <105354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105354#issuecomment-735466011
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm? Not sure I understand what you mean is the footgun here :-)

The fact we need to pipe all non-glibc nss calls via nscd should have been somewhat better documented as part of https://github.com/NixOS/nixpkgs/pull/86940, https://github.com/NixOS/nixpkgs/pull/87016 and https://github.com/NixOS/nixpkgs/pull/86010. I agree it's annoying, but nscd is the somewhat stable interface. Feel free to carry that discussion over here: https://github.com/NixOS/nixpkgs/issues/55276

If this service requires being able to resolve dynamic users on startup, it needs to add `After=nss-user-lookup.target` (maybe add a comment why).
Of course, it's ugly, but probably needed, as we don't know (and thus can't pass in statically) the user **id** in that iptables invocation (so need the lookup).

I'm against pulling in nscd for all other service that have `DynamicUser` enabled. It's really two different concepts here.

Services might perfectly fine work without being able to resolve their own username, and DynamicUser itself also happily is able to allocate temporary user ids without `nss_systemd` being available in the system at all - it's just resolving these user ids won't work.
