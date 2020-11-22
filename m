From: "dwoffinden" <dwoffinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dns-over-https: init at 2.2.2
Date: Sun, 22 Nov 2020 11:03:43 +0000
Message-ID: <104530.c731730481@nixpkgs.nixlore.dev>
In-Reply-To: <104530@nixpkgs.nixlore.dev>
References: <104530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104530#issuecomment-731730481
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As a note, knot-resolver (cc @vcunat) can do DoH. Which IMO is a protocol that really didn't need to be invented, but that's besides the point.

Thanks. knot-resolver does seem pretty powerful. And don't get me wrong, I'm not DoH's biggest fan either :)

> Unbound also supports serving DoH directly now (maybe not nicely in Unbound's NixOS module yet), and perhaps dnsdist is of note.

Nice, thanks, I didn't see that. If I can use Unbound directly, that'd remove my need for this package, and perhaps the PR should be withdrawn if nobody else needs it.

> BTW, the chain Unbound - DoH proxy - nginx feels a bit too long for my personal taste. And encrypting communication inside localhost doesn't really feel useful

In this case the nginx->doh localhost hop is unencrypted http, with nginx handling the TLS. This is actually the recommended setup: https://github.com/m13253/dns-over-https/blob/4f46b89febf08ad906be51765b1703cb61e2f90a/doh-server/doh-server.conf#L16

>  Perhaps it's just a bit weird to call a package exactly like the protocol itself, especially as DoH seems to be a highly competitive space.

Yep, I agree 100%, I was just following the upstream repo. I actually also found https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/dns/doh-proxy/default.nix and https://github.com/jedisct1/doh-server (no nixpkg), the SEO is really terrible in this space :)
