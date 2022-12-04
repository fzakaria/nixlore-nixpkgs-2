From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aerc: substitute awk in filters
Date: Sun, 04 Dec 2022 20:24:34 +0000
Message-ID: <204322.rc1039025112@nixpkgs.nixlore.dev>
In-Reply-To: <204322.patch.8a518d43000b@nixpkgs.nixlore.dev>
References: <204322@nixpkgs.nixlore.dev> <204322.patch.8a518d43000b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204322#discussion_r1039025112
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/aerc/default.nix b/pkgs/applications/networking/mailreaders/aerc/default.nix
> @@ -61,6 +62,9 @@ buildGoModule rec {
>        "${lib.makeBinPath [ ncurses ]}"
>      wrapProgram $out/share/aerc/filters/html --prefix PATH ":" \
>        ${lib.makeBinPath [ w3m dante ]}
> +    wrapProgram $out/share/aerc/filters/html-unsafe --prefix PATH ":" \
> +      ${lib.makeBinPath [ w3m dante ]}

```suggestion
      --prefix PATH : ${lib.makeBinPath [ ncurses ]}
    wrapProgram $out/share/aerc/filters/html \
      --prefix PATH : ${lib.makeBinPath [ w3m dante ]}
    wrapProgram $out/share/aerc/filters/html-unsafe \
      --prefix PATH : ${lib.makeBinPath [ w3m dante ]}
```
