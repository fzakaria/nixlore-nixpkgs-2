From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmTools: Make msize larger to silence warning
Date: Fri, 22 Oct 2021 16:56:17 +0000
Message-ID: <142577.c949806258@nixpkgs.nixlore.dev>
In-Reply-To: <142577@nixpkgs.nixlore.dev>
References: <142577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142577#issuecomment-949806258
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should set the default of [virtualisation.msize](https://github.com/NixOS/nixpkgs/blob/2526c085bf0328c297fe304b574d4c1183f6e78b/nixos/modules/virtualisation/qemu-vm.nix#L290) to the same value.
The msize also determines `/nix/store` VM read performance, so this is also relevant for VM guests which don't write via `9p` (like `runInLinuxVM` does).
