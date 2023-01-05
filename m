From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Treat any build/target host as non-local
Date: Thu, 05 Jan 2023 11:49:49 +0000
Message-ID: <148921.c1372118791@nixpkgs.nixlore.dev>
In-Reply-To: <148921@nixpkgs.nixlore.dev>
References: <148921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148921#issuecomment-1372118791
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would allow us to pass it `--target-host=foo --build-host=` to achieve a local build but it would behave inconsistently with `--build-host= --target-host=foo`.

Maybe we should introduce a separate `--local-build` flag that would disable the `buildHost="$targetHost"` step?
