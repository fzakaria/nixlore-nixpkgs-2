From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPerlPackage: fix patchShebangs when cross-compiling
Date: Mon, 17 Aug 2020 17:17:04 +0000
Message-ID: <95623.c675005150@nixpkgs.nixlore.dev>
In-Reply-To: <95623@nixpkgs.nixlore.dev>
References: <95623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95623#issuecomment-675005150
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the `or perl` part is not necessary. I guess I was thinking that native Perl did not use multiple outputs.

The important part is that plain `perl` adds both `perl.out` and `perl.dev` to `$HOST_PATH`, which we can avoid by explicitly specifying `perl.out`.
