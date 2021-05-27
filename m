From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] frr: init at 7.5.1
Date: Thu, 27 May 2021 01:52:21 +0000
Message-ID: <124506.rc640233470@nixpkgs.nixlore.dev>
In-Reply-To: <124506.patch.3f8c8678b769@nixpkgs.nixlore.dev>
References: <124506@nixpkgs.nixlore.dev> <124506.patch.3f8c8678b769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124506#discussion_r640233470
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/frr/default.nix b/pkgs/servers/frr/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    repo = pname;
> +    rev = "${pname}-${version}";
> +    sha256 = "0lzsvi3kl9zcd4k04vc3363z9v2yrp7wc8bziv6w9h5fznh2vkxp";
> +  };
> +
> +  buildInputs =
> +    [ readline net-snmp c-ares json_c python3 libyang openssl czmq ]
> +    ++ lib.optionals stdenv.isLinux [ libcap ];

```suggestion
  buildInputs = [ readline net-snmp c-ares json_c python3 libyang openssl czmq ]
    ++ lib.optionals stdenv.isLinux [ libcap ];
```
