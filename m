From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.libgcc: fix build
Date: Sun, 17 Oct 2021 15:05:35 +0000
Message-ID: <141993.c945141470@nixpkgs.nixlore.dev>
In-Reply-To: <141993@nixpkgs.nixlore.dev>
References: <141993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141993#issuecomment-945141470
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You sure about targetPlatform (the platform gcc produces binaries for), not hostPlatform (the platform gcc runs on)?

Either way, we should just be able to `hardeningDisable = [ "pie" ]`, because it's only enabled on Musl by default.
