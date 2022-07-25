From: "chriswarbo" <chriswarbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pre-commit: fix hook-tmpl patch
Date: Mon, 25 Jul 2022 09:38:04 +0000
Message-ID: <181299.c1193817184@nixpkgs.nixlore.dev>
In-Reply-To: <181299@nixpkgs.nixlore.dev>
References: <181299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181299#issuecomment-1193817184
X-GitHub-Login: chriswarbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> my concern is what happens when one doesn't use something that automatically installs the hooks, and ends up GCing their only copy of pre-commit since they don't have it in their PATH

Yes that's a problem, but it exists regardless of whether we prepend to PATH, append to PATH, or `exec` a single version (like this patch currently does). Altering PATH allows a system-wide copy to be used instead (either as an "override" if we append, or as a "fallback" if we prepend); whilst `exec` will simply fail.

The only alternative I can think of would be making invasive changes to pre-commit's `install` command, to create a Nix GC root. That doesn't seem justified, IMHO.
