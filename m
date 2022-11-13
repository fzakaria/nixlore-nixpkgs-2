From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/security/wrappers: simplifications and a fix for #98863
Date: Sun, 13 Nov 2022 21:24:33 +0000
Message-ID: <199599.c1312826062@nixpkgs.nixlore.dev>
In-Reply-To: <199599@nixpkgs.nixlore.dev>
References: <199599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199599#issuecomment-1312826062
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this solution is nicer with respect to usernamespaces. 
One idea to not increase the build time, what if the binary had a long string like `@@@@@@@@@@@@@@@@@@@@@@@@@@` as a template string which than gets truncated with `sed` to the correct name? Than we would not even need a gcc build for every wrapper. Otherwise this idea still looks good to me, I think we have to download stdenv with gcc and binutils most of the time anyway when building a nixos closure.
