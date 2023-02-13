From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: fix autopatching toolchains
Date: Mon, 13 Feb 2023 18:44:41 +0000
Message-ID: <216142.c1428470815@nixpkgs.nixlore.dev>
In-Reply-To: <216142@nixpkgs.nixlore.dev>
References: <216142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216142#issuecomment-1428470815
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, if the issue is just missing patchelf, why not just include it?
https://github.com/NixOS/nixpkgs/blob/2a14c003f0107c5a1ab6cee0306512dc39822f22/pkgs/development/mobile/androidenv/ndk-bundle/default.nix#L12-L13
Maybe I'm missing something, but what's stopping us from just doing:
```nix
  nativeBuildInputs = [ makeWrapper autoPatchelfHook ];
```
