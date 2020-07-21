From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontconfig_210: remove package
Date: Tue, 21 Jul 2020 04:44:35 +0000
Message-ID: <93562.c661630134@nixpkgs.nixlore.dev>
In-Reply-To: <93562@nixpkgs.nixlore.dev>
References: <93562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93562#issuecomment-661630134
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's a lot more of (now possibly unused) code - there's `make-fonts-conf.xsl` used to post-massage fontconfigs `/etc/fonts/font.conf` file to include `fontDirectories` - and to load files from the versioned subdir.
> 
> This is also exposed as `makeFontsConf` (which seems to be used in various places)
> 
> For now I decide to keep this, to not change too much at once, but I assume we might want to remove the configVersion parts in there, too.

Yeah, the XSL stylesheet does two things at once. The reason why it is used in the fontconfig derivation is precisely to introduce the versioned `include` so we cannot remove the `fontconfigConfigVersion` variable or fontconfig would no longer load its global configuration.
