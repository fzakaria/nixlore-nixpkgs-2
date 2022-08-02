From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/soju: add default for tlsCertificate
Date: Tue, 02 Aug 2022 15:43:04 +0000
Message-ID: <184845.r1059000619@nixpkgs.nixlore.dev>
In-Reply-To: <184845@nixpkgs.nixlore.dev>
References: <184845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184845#pullrequestreview-1059000619
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This should probably also be done for `tlsCertificateKey`, as well as making the configuration depend on both:
```diff
- tlsCfg = optionalString (cfg.tlsCertificate != null)
+ tlsCfg = optionalString (cfg.tlsCertificate != null && cfg.tlsCertificateKey != null)
