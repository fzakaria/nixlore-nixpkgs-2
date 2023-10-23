From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.cargoSetupHook: fix platform check
Date: Mon, 23 Oct 2023 11:20:49 +0000
Message-ID: <260068.c1774976452@nixpkgs.nixlore.dev>
In-Reply-To: <260068@nixpkgs.nixlore.dev>
References: <260068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260068#issuecomment-1774976452
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, so we should undo this

Yes.

> and replace `[target."${rust.toRustTarget stdenv.buildPlatform}"]` above with `[target."${rust.toRustTarget stdenv.hostPlatform}"]`, then? Because cargo should definitely never need to know the platform the setup hook was built on.

I think so.  Testing this.
