From: "vdot0x23" <vdot0x23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbimager: add variants
Date: Sun, 30 Oct 2022 10:23:03 +0000
Message-ID: <175096.c1296202714@nixpkgs.nixlore.dev>
In-Reply-To: <175096@nixpkgs.nixlore.dev>
References: <175096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175096#issuecomment-1296202714
X-GitHub-Login: vdot0x23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know what the rule of thumb is for having variants vs. making consumers of the package override, but I will take your word for it (and having Hydra build the variants sure is handy).

According the [upstream issue](https://gitlab.com/bztsrc/usbimager/-/issues/89) write-only depends on gtk, so I think the way forward is removing `usbimager-x11-wo` and then I test it :)

Should we make the package throw an error in case a consumer tries to build `usbimager-x11-wo` with an override or let them face the opaque error you got?
