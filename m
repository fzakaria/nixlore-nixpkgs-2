From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/matrix-synapse: migrate to rfc42 settings and formatter
Date: Fri, 04 Mar 2022 22:45:19 +0000
Message-ID: <158605.rc819966764@nixpkgs.nixlore.dev>
In-Reply-To: <158605.rc815501178@nixpkgs.nixlore.dev>
References: <158605@nixpkgs.nixlore.dev> <158605.rc815501178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158605#discussion_r819966764
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-synapse.nix b/nixos/modules/services/matrix/matrix-synapse.nix
> @@ -0,0 +1,768 @@
> [...]
> +                  compress = true;
> +                } {
> +                  names = [
> +                    "federation"
> +                  ];
> +                  compress = false;
> +                } ];
> +              } ];

I think alejandra is the most promising formatter these days. I have no strong opinion either.

https://kamadorueda.github.io/alejandra/?before=%7B%0A++default+%3D+%5B%7B%0A++++port+%3D+8448%3B%0A++++bind_address+%3D+%22%22%3B%0A++++type+%3D+%22http%22%3B%0A++++tls+%3D+true%3B%0A++++x_forwarded+%3D+false%3B%0A++++resources+%3D+%5B%0A++++++%7B+names+%3D+%5B%22client%22%5D%3B+compress+%3D+true%3B+%7D%0A++++++%7B+names+%3D+%5B%22federation%22%5D%3B+compress+%3D+false%3B+%7D%0A++++%5D%3B%0A++%7D%5D%3B%0A%7D
