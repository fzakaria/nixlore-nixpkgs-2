From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nginxMainline: enable ktls support
Date: Mon, 10 Jan 2022 01:41:59 +0000
Message-ID: <147027.c1008481115@nixpkgs.nixlore.dev>
In-Reply-To: <147027@nixpkgs.nixlore.dev>
References: <147027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147027#issuecomment-1008481115
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks nginx on platforms without valgrind support (armv6l-linux in my case) because tengine transitively depends on valgrind. Even though tengine is not actually used by default, just evaluating it for the `cfg.package != pkgs.tengine` check triggers the unsupported platform error.
