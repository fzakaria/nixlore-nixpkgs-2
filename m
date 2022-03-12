From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: synapse will not start if services.matrix-synapse.settings.trusted_key_servers does not specify verify_keys
Date: Sat, 12 Mar 2022 18:25:22 +0000
Message-ID: <163669.c1065936380@nixpkgs.nixlore.dev>
In-Reply-To: <163669@nixpkgs.nixlore.dev>
References: <163669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163669#issuecomment-1065936380
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also happens if you add a trusted key server that isn't matrix.org (which is advisable, to reduce centralisation). From looking at the code in https://github.com/matrix-org/synapse/blob/develop/synapse/config/key.py I think the empty set has the same effect, so can this not be made the default for `verify_keys`?
