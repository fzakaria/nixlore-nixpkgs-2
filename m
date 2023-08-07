From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mpv: 1.0.1 -> 1.0.4
Date: Mon, 07 Aug 2023 17:44:59 +0000
Message-ID: <246785.c1668331961@nixpkgs.nixlore.dev>
In-Reply-To: <246785@nixpkgs.nixlore.dev>
References: <246785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246785#issuecomment-1668331961
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR broke the build of the `jellyfin-mpv-shim` package:

```
ERROR: Could not find a version that satisfies the requirement python-mpv (from jellyfin-mpv-shim) (from versions: none)
ERROR: No matching distribution found for python-mpv
```

Please be careful to run `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` to check for downstream breakage.

I think it has to do with https://github.com/jaseg/python-mpv/commit/d34b6252f7c3a02e9bcde8f690c0c8e941ef898d, where they renamed the package name, which is a breaking change.

@onny can you revert the changes? And check if other downstream user of python-mpv packages need contributions / patching before applying this update?
