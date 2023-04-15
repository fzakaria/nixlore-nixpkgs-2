From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autoPatchelfHook does not understand dlopen()
Date: Sat, 15 Apr 2023 18:10:07 +0000
Message-ID: <225963.c1509917801@nixpkgs.nixlore.dev>
In-Reply-To: <225963@nixpkgs.nixlore.dev>
References: <225963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225963#issuecomment-1509917801
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it's reasonable to expect that libgcc_s is automatically a part of stdenv 

Well I mean it already is, in the sense of `nix-store -qR`.  But `autoPatchelfHook` isn't finding it.

> – and thus is findable here by default. (IIRC auto-patchelf will only link what's required.)

Yeah it was not really super clear to me exactly *what* `autoPatchelfHook` searches.  I will reverse-engineer that from `autoPatchelfHook` (and document it) unless somebody already knows.
