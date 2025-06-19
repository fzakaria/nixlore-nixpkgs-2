From: "tboettch" <tboettch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Handbrake: Cannot load libnvidia-encode.so.1
Date: Thu, 19 Jun 2025 04:56:03 +0000
Message-ID: <244934.c2986605677@nixpkgs.nixlore.dev>
In-Reply-To: <244934@nixpkgs.nixlore.dev>
References: <244934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244934#issuecomment-2986605677
X-GitHub-Login: tboettch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding this to my overlays (or directly on the package reference) works for me:
```nix
handbrake = prev.handbrake.overrideAttrs(previous: {
    nativeBuildInputs = (previous.nativeBuildInputs or []) ++ [ pkgs.autoAddDriverRunpath ];
});
```
