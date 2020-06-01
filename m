From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchelf: increase the page size alignment on Aarch64 to support 64K pages
Date: Mon, 01 Jun 2020 16:40:02 +0000
Message-ID: <89317.c636976649@nixpkgs.nixlore.dev>
In-Reply-To: <89317@nixpkgs.nixlore.dev>
References: <89317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89317#issuecomment-636976649
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this change leaves cross-compilation to aarch64 as "broken" as it is now -- patchelf doesn't know about the target architecture being patched, so it will just use the 4K value from the host instead.

The better solution would be something like https://github.com/NixOS/patchelf/pull/80 .
