From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] UTM: fix meta.mainProgram field
Date: Mon, 03 Apr 2023 05:26:25 +0000
Message-ID: <224435.c1493684796@nixpkgs.nixlore.dev>
In-Reply-To: <224435@nixpkgs.nixlore.dev>
References: <224435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224435#issuecomment-1493684796
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh hmm..

I believe `lib.getExe` and friends also use `mainProgram`. I believe the relative path will work but I'd rather have `bin/UTM` exist than have an empty `bin` but creating a symlink does not seem to work (UTM seems to look for files in the wrong places).

Perhaps we can make a wrapper, like `SwiftBar` does?
https://github.com/NixOS/nixpkgs/blob/2448665c1674b625d2c5be762da9f61d3f648943/pkgs/os-specific/darwin/swiftbar/default.nix#L30-L31
