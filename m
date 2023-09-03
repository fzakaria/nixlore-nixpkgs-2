From: "tengkuizdihar" <tengkuizdihar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Init Treedome Package
Date: Sun, 03 Sep 2023 09:28:17 +0000
Message-ID: <253047.c1704067459@nixpkgs.nixlore.dev>
In-Reply-To: <253047@nixpkgs.nixlore.dev>
References: <253047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253047#issuecomment-1704067459
X-GitHub-Login: tengkuizdihar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will do, sorry this shouldve been a draft pr lol, its not ready yet im
still tinkering with it

On Sun, 3 Sept 2023, 15:26 Daniel Nagy, ***@***.***> wrote:

> ***@***.**** commented on this pull request.
> ------------------------------
>
> In pkgs/applications/misc/treedome/default.nix
> <https://github.com/NixOS/nixpkgs/pull/253047#discussion_r1314174915>:
>
> > +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin/
> +    mkdir -p $out/share/
> +
> +    cp target/release/bundle/deb/treedome_0.0.0_amd64/data/usr/bin/treedome $out/bin/treedome
> +    cp -R target/release/bundle/deb/treedome_0.0.0_amd64/data/usr/share/** $out/share/
> +  '';
> +
> +  meta = with lib; {
> +    description = "A local-first, encrypted, note taking application with tree-like structures, all written and saved in markdown.";
> +    homepage = "https://gitlab.com/treedome/treedome";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ tengkuizdihar ];
>
> Can you add mainProgram = "treedome"; ?
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/253047#pullrequestreview-1608453975>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AFIOKCU4DL6FWK7743VZKMTXYQ5NBANCNFSM6AAAAAA4JB65AY>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
