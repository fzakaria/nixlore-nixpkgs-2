From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/tests/vscodium-wayland: init
Date: Sat, 20 Nov 2021 09:29:09 +0000
Message-ID: <123680.rc753655592@nixpkgs.nixlore.dev>
In-Reply-To: <123680.patch.6b9977942adb@nixpkgs.nixlore.dev>
References: <123680@nixpkgs.nixlore.dev> <123680.patch.6b9977942adb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123680#discussion_r753655592
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vscodium.nix b/nixos/tests/vscodium.nix
> @@ -1,47 +1,64 @@
> [...]
> -    # Start VSCodium with a file that doesn't exist yet
> -    machine.fail("ls /home/alice/foo.txt")
> -    machine.succeed("su - alice -c 'codium foo.txt' >&2 &")
> +        machine.send_key('ctrl-n')
> +        machine.wait_for_text('Untitled')
> +        machine.screenshot('empty_editor')
>  
> -    # Wait for the window to appear

I think you could keep the comments in your improved version of the test.
