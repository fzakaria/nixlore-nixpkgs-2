From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Alacritty does not include glibc in rpath
Date: Sun, 05 Mar 2023 14:57:57 +0000
Message-ID: <219213.c1455114967@nixpkgs.nixlore.dev>
In-Reply-To: <219213@nixpkgs.nixlore.dev>
References: <219213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219213#issuecomment-1455114967
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIU `glibc` does not have to be in `RPATH`: those paths are already present in `ld.so` specified in in `INTERP` section. I suspect you are using `ldd` from the host system and thus use it's interpreter, not `alacritty`'s. Try `lddtree` from `pax-utils`. More direct way to se what loads what is to run it via `LD_DEBUG=files alacritty`.

I suspect you are loading wrong `glibc` via `mesa` drivers.
