From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hugo on darwin can't download modules with openssl error, STORE routines::unregistered scheme
Date: Wed, 26 Jul 2023 01:10:31 +0000
Message-ID: <245185.c1650815354@nixpkgs.nixlore.dev>
In-Reply-To: <245185@nixpkgs.nixlore.dev>
References: <245185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245185#issuecomment-1650815354
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, digging into the rationale for the darwin patch, it sounds like this was added in https://github.com/NixOS/nixpkgs/pull/24203 in 2017, where the intent was to pull the ca bundle from the default profile; I'm not sure what the "default" profile is supposed to be, but my machines do not have that (they have a "system" profile, and per-user / per-container ones, but none named "default").

My suspicion is that this is a stale customization and can be removed, especially as [nix-darwin now manages](https://daiderd.com/nix-darwin/manual/index.html#opt-security.pki.certificateFiles) the "normal" ssl CA bundle file under `/etc/ssl/certs/ca-certificates.crt` just like NixOS does.

What do you think, @abathur, should we remove that darwin patch from openssl & use the other patch?
