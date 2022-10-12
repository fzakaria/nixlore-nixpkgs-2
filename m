From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.vscodium: allow more expressions to satisfy save file dialog
Date: Wed, 12 Oct 2022 12:03:50 +0000
Message-ID: <195650.rc993368044@nixpkgs.nixlore.dev>
In-Reply-To: <195650.rc993295912@nixpkgs.nixlore.dev>
References: <195650@nixpkgs.nixlore.dev> <195650.rc993295912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195650#discussion_r993368044
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vscodium.nix b/nixos/tests/vscodium.nix
> @@ -70,15 +70,15 @@ let
> [...]
>              machine.send_key('ret')
>  
>              # (the default filename is the first line of the file)
>              machine.wait_for_file(f'/home/alice/{test_string}')
>  
> -        machine.send_key('ctrl-q')
> -        machine.wait_until_fails('pgrep -x codium')
> +        # machine.send_key('ctrl-q')

Not sure _why_ they fail, but they do... Vscode simply sometimes swallows the `ctrl-q`, which would still cause it to hang
