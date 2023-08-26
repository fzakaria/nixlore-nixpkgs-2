From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmware-workstation 17 does not start under (X)Wayland
Date: Sat, 26 Aug 2023 18:53:16 +0000
Message-ID: <250944.c1694480824@nixpkgs.nixlore.dev>
In-Reply-To: <250944@nixpkgs.nixlore.dev>
References: <250944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250944#issuecomment-1694480824
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, so I narrowed it down to a misconfiguration on my end: `GDK_BACKEND=wayland`
Setting it to `GDK_BACKEND=wayland,x11` (or not setting the variable at all) makes it start. Though all the menus are invisible/broken, but I think that's a separate issue.

I changed my mind on "fixing" it in vmware workstation's variables, as that'll break more apps than just this one.
