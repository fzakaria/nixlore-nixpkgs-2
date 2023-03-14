From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildDotnetModule: solution-level --output option no longer valid for build-related commands
Date: Tue, 14 Mar 2023 09:33:46 +0000
Message-ID: <220985.c1467733345@nixpkgs.nixlore.dev>
In-Reply-To: <220985@nixpkgs.nixlore.dev>
References: <220985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220985#issuecomment-1467733345
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@raphaelr I have made the repro and updated the bug report. My original build failure was due to a separate issue (you can find a fix in the repro `src/default.nix`), but warning mentioned in this issue was still bothering me. As you can see with proposed changes the warning is gone. However running `nixpkgs-review pr 221002` is failing on `netcoredbg` with hash mismatch, which is not happening if I run `nix-build -A netcoredbg` on both master and  the pr branch.
