From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {,nixos/}rkvm: init
Date: Mon, 16 Oct 2023 12:16:31 +0000
Message-ID: <250792.rc1360567824@nixpkgs.nixlore.dev>
In-Reply-To: <250792.rc1360553212@nixpkgs.nixlore.dev>
References: <250792@nixpkgs.nixlore.dev> <250792.rc1360553212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250792#discussion_r1360567824
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rkvm/default.nix b/pkgs/tools/misc/rkvm/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  meta = with lib; {
> +    description = "Virtual KVM switch for Linux machines";
> +    homepage = "https://github.com/htrefil/rkvm";
> +    changelog = "https://github.com/htrefil/rkvm/releases/tag/${version}";
> +    license = licenses.mit;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ ckie ];
> +  };

Hmm. Not quite sure. There are lots of other multi-binary packages where there isn't a definitive "main" binary. I.e. `redis` chooses `redis-client` as its main binary.

The README of rkvm mentions this:

> - Since rkvm-server grabs all input, i's a good idea to do a test run first to make sure you won't end up
>   being unable to user your keyboard and/or mouse because your display server is not properly configured to receive input from rkvm.
> 
>   Run the following command to start rkvm-server for 15 seconds to test that your keyboard, mouse, etc. works properly:
>   ```
>   # rkvm-server /etc/rkvm/server.toml --shutdown-after 15
>   ```

So perhaps the server should be the main binary?
