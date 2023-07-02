From: "TomMD" <TomMD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools buildImage's contents (and config) nukes the prior layer's files for linked directories
Date: Sun, 02 Jul 2023 16:44:41 +0000
Message-ID: <240919.c1616728148@nixpkgs.nixlore.dev>
In-Reply-To: <240919@nixpkgs.nixlore.dev>
References: <240919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240919#issuecomment-1616728148
X-GitHub-Login: TomMD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Yes, that turns out to be the exact issue. `/bin` is a soft link and the `copyToRoot` effectively creates a real `/bin` directory with the only contents being my one derivation. I'll have to consider best options. Thanks.
