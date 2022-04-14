From: "ratsclub" <ratsclub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aerc: simplify derivation
Date: Thu, 14 Apr 2022 22:01:44 +0000
Message-ID: <168714.rc850840570@nixpkgs.nixlore.dev>
In-Reply-To: <168714.rc850838873@nixpkgs.nixlore.dev>
References: <168714@nixpkgs.nixlore.dev> <168714.rc850838873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168714#discussion_r850840570
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/aerc/default.nix b/pkgs/applications/networking/mailreaders/aerc/default.nix
> @@ -66,6 +61,7 @@ buildGoModule rec {
>        "$out/share/aerc/filters:${lib.makeBinPath [ ncurses ]}"
>      wrapProgram $out/share/aerc/filters/html --prefix PATH ":" \
>        ${lib.makeBinPath [ w3m dante ]}
> +    wrapPythonProgramsIn $out/share/aerc/filters "$out $pythonPath"

I guess you can remove it.
