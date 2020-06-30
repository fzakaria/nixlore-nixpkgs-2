From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: impossible to link (ld / clang) liboping on macOS Big Sur 11 Beta
Date: Tue, 30 Jun 2020 14:11:58 +0000
Message-ID: <91748.c651817495@nixpkgs.nixlore.dev>
In-Reply-To: <91748@nixpkgs.nixlore.dev>
References: <91748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91748#issuecomment-651817495
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a general issue on Big Sur and not specific to `liboping`. For example, I can also reproduce this using:
```
nix-build --check -A hello '<nixpkgs>'
```
The issue comes down to the new dyld cache and the subsequent removal of libraries from their usual filesystem locations. I am currently experimenting with updating the linker to address this issue. I will open a PR and mention it here, if I find a solution.
