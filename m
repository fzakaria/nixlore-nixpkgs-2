From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cyclone-scheme: include binutils and libck
Date: Sat, 14 Nov 2020 13:16:27 +0000
Message-ID: <103700.c727205935@nixpkgs.nixlore.dev>
In-Reply-To: <103700@nixpkgs.nixlore.dev>
References: <103700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103700#issuecomment-727205935
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue seems to be with [this](https://github.com/justinethier/cyclone-bootstrap/blob/816cfaaa90a6df52a62fef186180bc5961df6dcc/scheme/eval.sld#L774-L786) code in the bootstrap, which is essentially a wrapper around the `dlopen` C function. It needs to be modified to point to the shared libraries in the Nix store. Alternatively one could try using `wrapProgram` in the fixup phase.
