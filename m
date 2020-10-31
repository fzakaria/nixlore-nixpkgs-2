From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/firefox: add audio subtest
Date: Sat, 31 Oct 2020 17:59:21 +0000
Message-ID: <102249.rc515522396@nixpkgs.nixlore.dev>
In-Reply-To: <102249.patch.f7904ca45b9c@nixpkgs.nixlore.dev>
References: <102249@nixpkgs.nixlore.dev> <102249.patch.f7904ca45b9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102249#discussion_r515522396
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/firefox.nix b/nixos/tests/firefox.nix
> @@ -11,26 +11,99 @@ import ./make-test-python.nix ({ pkgs, esr ? false, ... }: {
> [...]
> +        description = "Record NixOS test audio to /tmp/record.wav";
> +        script = "${pkgs.alsaUtils}/bin/arecord -D recorder -f S16_LE -r48000 /tmp/record.wav";
> +      };
> +
>      };
>  
>    testScript = ''
> +      def record_audio(machine: None) -> None:

Why is `machine`'s type `None`?
