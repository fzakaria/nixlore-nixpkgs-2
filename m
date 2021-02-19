From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: add musescore
Date: Fri, 19 Feb 2021 17:33:35 +0000
Message-ID: <111643.rc579355524@nixpkgs.nixlore.dev>
In-Reply-To: <111643.patch.86ddb8bc9350@nixpkgs.nixlore.dev>
References: <111643@nixpkgs.nixlore.dev> <111643.patch.86ddb8bc9350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111643#discussion_r579355524
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/musescore.nix b/nixos/tests/musescore.nix
> @@ -0,0 +1,36 @@
> [...]
> +  in ''
> +    start_all()
> +    machine.wait_for_x()
> +
> +    # start KeePassXC window
> +    machine.execute("su - alice -c mscore &")
> +
> +    machine.wait_for_text("MuseScore")

Would it be possible to actually do something in the app? Even just saving an empty file? This test could be satisfied by the main window opening without drawing and the DE drawing a "MuseScore is not responding" dialog.

It would be nice to at least input `<C-x>` and check that the target file exists. That we we know that input handling is working with is some test of the application booting.
