From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: improved swtpm support
Date: Tue, 12 Oct 2021 00:28:33 +0000
Message-ID: <141242.c940558042@nixpkgs.nixlore.dev>
In-Reply-To: <141242@nixpkgs.nixlore.dev>
References: <141242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141242#issuecomment-940558042
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if this is the proper solution? The prefix given be `--localstatedir` ends up getting used as a prefix in the generated`$out/etc/swtpm-localca.conf`. Preferably, this prefix should be `/var`

Ah ok, sorry, now I understood the issue. The issue is just the generated path on `$out/etc/swtpm-localca.conf`, everything else seems fine. Another option maybe would be to do something like this:
```
cat  > $out/etc/swtpm-localca.conf <<EOF
statedir = /var/lib/swtpm-localca
signingkey = /var/lib/swtpm-localca/signkey.pem
issuercert = /var/lib/swtpm-localca/issuercert.pem
certserial = /var/lib/swtpm-localca/certserial
EOF
```
Would be slightly clear what is happening, but I think the proposed fix is fine.

WDYT @sternenseemann?
