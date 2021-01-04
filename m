From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zathura: fix fish completions
Date: Mon, 04 Jan 2021 18:42:25 +0000
Message-ID: <108413.rc551496373@nixpkgs.nixlore.dev>
In-Reply-To: <108413.patch.09f63b8b4cbb@nixpkgs.nixlore.dev>
References: <108413@nixpkgs.nixlore.dev> <108413.patch.09f63b8b4cbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108413#discussion_r551496373
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/zathura/wrapper.nix b/pkgs/applications/misc/zathura/wrapper.nix
> @@ -7,10 +7,16 @@ symlinkJoin {
> [...]
> +  in ''
>      makeWrapper ${zathura_core.bin}/bin/zathura $out/bin/zathura \
>        --prefix PATH ":" "${lib.makeBinPath [ file ]}" \
>        --add-flags --plugins-dir="$out/lib/zathura"
> +
> +    rm "$out/${fishCompletion}"
> +    substitute "${zathura_core.out}/${fishCompletion}" "$out/${fishCompletion}" \
> +      --replace "${zathura_core.out}" "$out"

`substituteInPlace`?
