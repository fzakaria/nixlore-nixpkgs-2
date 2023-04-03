From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Scream does not compile with Jack support when enabled
Date: Mon, 03 Apr 2023 16:27:25 +0000
Message-ID: <224467.c1494629419@nixpkgs.nixlore.dev>
In-Reply-To: <224467@nixpkgs.nixlore.dev>
References: <224467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224467#issuecomment-1494629419
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #224493. In the meantime, you can try:
```
nixpkgs.overlays = [ (final: prev: {
  scream = (prev.scream.override { jackSupport = true; }).overrideAttrs (old: {
    buildInputs = old.buildInputs ++ [ final.soxr ];
  });
}) ]
