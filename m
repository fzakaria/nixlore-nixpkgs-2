From: "esotericnonsense" <esotericnonsense@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmer: Add cargo hashes for Python 3.6/3.7/3.9 support
Date: Tue, 12 Jan 2021 18:54:50 +0000
Message-ID: <109039.c758865832@nixpkgs.nixlore.dev>
In-Reply-To: <109039@nixpkgs.nixlore.dev>
References: <109039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109039#issuecomment-758865832
X-GitHub-Login: esotericnonsense
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer makes sense; are there any other examples in nixpkgs I may be able to look at for reference?

I had just manually run something like this (actually opened in 4 terminals and ran in parallel)

```
versions=( "36" "37" "38" "39" ); for x in "${versions[@]}"; do nix-build -A "python${x}Packages.wasmer"; done
```

and then just copy pasted the hashes in. It seems far easier to re-use nix's output than to independently figure out the cargo hash and paste it in.
