From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: switch the default sandbox shell from busybox to dash
Date: Tue, 06 Jul 2021 12:02:04 +0000
Message-ID: <129428.c874699937@nixpkgs.nixlore.dev>
In-Reply-To: <129428@nixpkgs.nixlore.dev>
References: <129428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129428#issuecomment-874699937
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possible caveat: some "incorrect" builds might break, and it's rather inconvenient that the change is impure.  For example (thanks `@sternenseemann`), the busybox `sh` apparently supports `[[ condition ]]`.

For reference, builds should try to mostly avoid the impure `/bin/sh` and certainly shouldn't assume it has bash features, e.g. see https://github.com/NixOS/nixpkgs/issues/183 , but that might still make this PR very painful.
