From: "cransom" <cransom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fireqos: add state directory
Date: Sat, 21 Oct 2023 17:41:33 +0000
Message-ID: <246417.c1773874212@nixpkgs.nixlore.dev>
In-Reply-To: <246417@nixpkgs.nixlore.dev>
References: <246417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246417#issuecomment-1773874212
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why a `tmpfiles` rule rather than adding `RuntimeDirectory` or `StateDirectory` to the service definition?

Thanks for the question and apologies for the very delayed response. (Runtime|State)Directory don't allow absolute paths and they'd exist somewhere in /var/lib. Unfortunately, fireqos's default directory is /run/fireqos and overriding it would require multiple fixes to both fireqos and netdata in order for the magic behind the scenes to work.
