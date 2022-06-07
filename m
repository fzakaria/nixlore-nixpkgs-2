From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wfdb: init at 10.6.2
Date: Tue, 07 Jun 2022 02:33:08 +0000
Message-ID: <176334.rc890712853@nixpkgs.nixlore.dev>
In-Reply-To: <176334.patch.ea894638b4a3@nixpkgs.nixlore.dev>
References: <176334@nixpkgs.nixlore.dev> <176334.patch.ea894638b4a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176334#discussion_r890712853
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/wfdb/default.nix b/pkgs/tools/misc/wfdb/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ];
> +
> +  # Avoid tests that need the network
> +  WFDB_NO_NET_CHECK = 1;
> +  # Library checks are run during build phase already. doCheck adds the application tests
> +  doCheck = true;
> +  # Checks need the library and application binaries installed
> +  preCheck = ''

It makes no sense. It should be an installCheck.
