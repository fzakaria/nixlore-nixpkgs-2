From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zathura: move texlive to nativeBuildInputs
Date: Wed, 05 Apr 2023 23:58:59 +0000
Message-ID: <224902.c1498305641@nixpkgs.nixlore.dev>
In-Reply-To: <224902@nixpkgs.nixlore.dev>
References: <224902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224902#issuecomment-1498305641
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zathura links against libsynctex from texlive:
```
➜ ldd /nix/store/xa8bp79a6hshyybj6axm5lx2b0cs2p42-zathura-0.5.2-bin/bin/.zathura-wrapped | grep tex                                         
	libsynctex.so.2 => /nix/store/fk63dq5f963q3x0pn9nfc1ar9yhql7bn-texlive-bin-2022/lib/libsynctex.so.2 (0x00006982ff116000)
```

Are you sure texlive is used at build time? for what?

(zathura doesn't build with with strictDeps because of other issues)
