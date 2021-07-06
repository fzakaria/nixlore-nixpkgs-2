From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init vikunja package and module
Date: Tue, 06 Jul 2021 18:24:25 +0000
Message-ID: <126531.rc664784016@nixpkgs.nixlore.dev>
In-Reply-To: <126531.rc664678536@nixpkgs.nixlore.dev>
References: <126531@nixpkgs.nixlore.dev> <126531.rc664678536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126531#discussion_r664784016
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/vikunja/api.nix b/pkgs/servers/web-apps/vikunja/api.nix
> @@ -0,0 +1,57 @@
> [...]
> +          if [[ $@ = "describe --tags --always --abbrev=10" ]]; then
> +              echo "${version}"
> +          else
> +              >&2 echo "Unknown command: $@"
> +              exit 1
> +          fi
> +        '';
> +      in [ fakeGit mage ];

It would be possible to always output `version`, but that would be kind of a dirty hack in my opinion. At least I don't know an easier way
