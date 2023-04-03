From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blockers for dropping the unsupported LibreSSL 3.4
Date: Mon, 03 Apr 2023 00:34:30 +0000
Message-ID: <216207.c1493487814@nixpkgs.nixlore.dev>
In-Reply-To: <216207@nixpkgs.nixlore.dev>
References: <216207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216207#issuecomment-1493487814
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m working on a fix for #223977, which drops the dependency on `libressl_3_4` from `darwin.network_cmds` by unconditionally dropping Unbound from the build (instead of only on aarch64-darwin). Apple doesn’t even include Unbound in macOS anymore, and it’s not present in newer source releases. That should remove `darwin.network_cmds` as a blocker for dropping LibreSSL 3.4.
