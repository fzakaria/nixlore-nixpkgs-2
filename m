From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: helvum build fails with multiple pkg-config's errors
Date: Tue, 30 Nov 2021 13:30:43 +0000
Message-ID: <148012.c982638963@nixpkgs.nixlore.dev>
In-Reply-To: <148012@nixpkgs.nixlore.dev>
References: <148012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148012#issuecomment-982638963
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll test if adding `graphene gtk4.dev` to `buildInputs` fixes it. May take a while...

Nope, it doesn't. I have looked into `gtk4`'s `-dev/nix-support/propagated-build-inputs` and it already contains `graphene`, so adding `graphene` shouldn't be necessary. I don't know what's wrong with `gtk4.pc` tho, maybe it doesn't correctly get added to `$PKG_CONFIG_PATH`...
