From: "cizra" <cizra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tdm: The Dark Mod fails to start on NixOS 20.09
Date: Tue, 29 Sep 2020 05:30:03 +0000
Message-ID: <98936.c700435928@nixpkgs.nixlore.dev>
In-Reply-To: <98936@nixpkgs.nixlore.dev>
References: <98936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98936#issuecomment-700435928
X-GitHub-Login: cizra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2. would require patching the path to ELF interpreter, along with worrying
about lib dependencies.

1. is complicated: TDM players are accustomed to dowloading extra missions,
which requires a writable directory to hold the data. Do you have a
proposal how to do this securely? Hardlinking the default install to /home
would break if /home is on a different FS. Suid wrappers smell.
World-writable bits in /nix smell too.

On Tue, Sep 29, 2020, 08:15 Tom F <notifications@github.com> wrote:

> Is it possible to have NixOS stable not break when upstream changes?
>
> Either:
> (a) NixOS stable should include the TDM assets (in which case tdm_update
> is not needed)
> (b) pkgs.tdm becomes solely a shim to grab assets from the TDM assets, so
> it doesn't matter which version of pkgs.tdm is used.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/98936#issuecomment-700431332>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAQIQF37BI3GEOHELUNVNKTSIFUO5ANCNFSM4R3QCTZQ>
> .
>
