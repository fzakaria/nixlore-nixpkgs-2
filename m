From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-appservice-irc: init at 0.20.1
Date: Sun, 30 Aug 2020 15:06:47 +0000
Message-ID: <95854.rc479781074@nixpkgs.nixlore.dev>
In-Reply-To: <95854.rc479767392@nixpkgs.nixlore.dev>
References: <95854@nixpkgs.nixlore.dev> <95854.rc479767392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95854#discussion_r479781074
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix b/pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  meta = with lib; {
> +    description = "Node.js IRC bridge for Matrix";
> +    maintainers = with maintainers; [ puffnfresh jjjollyjim ];
> +    homepage = "https://github.com/matrix-org/matrix-appservice-irc";
> +    license = licenses.asl20;
> +  };
> +
> +  passthru.tests.matrix-appservice-irc = nixosTests.matrix-appservice-irc;

I'm not sure if I like this: I'd like to see `matrix-synapse.tests` building even if this package breaks.
