From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: allow for empty/unmanaged configs
Date: Thu, 03 Nov 2022 13:54:06 +0000
Message-ID: <198691.c1302150179@nixpkgs.nixlore.dev>
In-Reply-To: <198691@nixpkgs.nixlore.dev>
References: <198691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198691#issuecomment-1302150179
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winterqt Correct. 

If the user runs a nondeclarative config, `mutableSettings` needs to be true either way to make sense (which is the default value). So by changing the condition of the assertion, it might be a bit more relaxed, but it allows for nondeclarative configs.

By making `settings` `null`able, we also allow for completely non-declarative configurations, as we need some condition (which previously was `settings == {}`) to check whether there are any declarative options to merge with the existing config.
