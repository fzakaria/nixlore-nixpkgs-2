From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] etesync-web: init at 0.6.1, nixos/etesync-web: init module and test
Date: Tue, 20 Jul 2021 21:13:15 +0000
Message-ID: <130680.rc673497733@nixpkgs.nixlore.dev>
In-Reply-To: <130680.rc672848543@nixpkgs.nixlore.dev>
References: <130680@nixpkgs.nixlore.dev> <130680.rc672848543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130680#discussion_r673497733
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/etesync-web.nix b/nixos/modules/services/web-apps/etesync-web.nix
> @@ -0,0 +1,50 @@
> [...]
> +        type = types.str;
> +        description = ''
> +          The hostName to serve etesync-web from
> +        '';
> +      };
> +      defaultServer = mkOption {
> +        type = with types; nullOr str;
> +        default = if etebaseHost != "0.0.0.0" then etebaseHost else null;

> I suggest default = "0.0.0.0". The resulting package will be cached anyway due to the test.

Thats not a working or sane default. If you enable etesync-web without an etebase server then the best default is the official etebase server instance(etesync.com). That way etesync-web will actually work without setting a server. 0.0.0.0 doesn't really mean anything.
