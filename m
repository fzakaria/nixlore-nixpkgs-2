From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kresd service: switch .listenDoH to new implementation
Date: Tue, 24 Nov 2020 14:40:53 +0000
Message-ID: <103633.c733016731@nixpkgs.nixlore.dev>
In-Reply-To: <103633@nixpkgs.nixlore.dev>
References: <103633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103633#issuecomment-733016731
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're interested in auto-reloading the certificate (which should be a fairly reliable methon, I expect), there's [a way](https://gitlab.nic.cz/knot/knot-resolver/-/issues/598#note_167796).  Note that it uses lua cqueues, so you'd still need it to add e.g. through `extraFeatures = true` (though that option's a little over-kill for that case).

Better upstream docs for explicit reloads will be incoming soon, but I'd personally think that's a little harder to integrate.
