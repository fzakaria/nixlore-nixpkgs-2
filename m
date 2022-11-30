From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] headscale: 0.16.4 -> 0.17.0
Date: Wed, 30 Nov 2022 14:11:48 +0000
Message-ID: <203694.c1332209500@nixpkgs.nixlore.dev>
In-Reply-To: <203694@nixpkgs.nixlore.dev>
References: <203694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203694#issuecomment-1332209500
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the `noise.private_key_path` is required (instead of `private_key_path`) now and not set by default.

So I've added an option that defaults to `${dataDir}/noise_private.key` (the option can't be simply renamed as  the key is not supposed to be reused https://github.com/juanfont/headscale/issues/526#issuecomment-1079795935).

We can deprecate the legacy one in the future, I think?
