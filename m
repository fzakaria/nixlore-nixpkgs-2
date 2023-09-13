From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchDebianPatch: allow patches without extensions
Date: Wed, 13 Sep 2023 18:07:14 +0000
Message-ID: <253661.r1625147698@nixpkgs.nixlore.dev>
In-Reply-To: <253661@nixpkgs.nixlore.dev>
References: <253661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253661#pullrequestreview-1625147698
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Artturin made me realise it might be best to go
```nix
{ pname, version, debianRevision ? null, patch, hash,
  area ? "main", name ? patch }: ...
```

and fix the derivations which currently use `fetchDebianPatch`
