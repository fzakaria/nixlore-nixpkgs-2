From: "N4CH723HR3R" <N4CH723HR3R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Sat, 31 Jan 2026 19:52:32 +0000
Message-ID: <225601.c3829210186@nixpkgs.nixlore.dev>
In-Reply-To: <225601@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#issuecomment-3829210186
X-GitHub-Login: N4CH723HR3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > we are currently running validateConfig on the config without any credential substitution that might cause some issues but its improbable
>
> I2pd doesn't do a good job in validating its config, so right now we only look for misspelled parameters and can't even check tunnel configs, where secrets are probably the most useful. But basically yeah, with proper validation, we would also need something like mkSecretWith { placeholder = "..."; } <path>, allowing replacing with a safe placeholder parameter during validation.

mkSecrets is also quite useful for hiding something like the port since it can be used to narrow down which router might be yours
