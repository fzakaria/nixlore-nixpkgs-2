From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add NordVPN Package and Module
Date: Fri, 06 Aug 2021 06:51:28 +0000
Message-ID: <132082.rc683990766@nixpkgs.nixlore.dev>
In-Reply-To: <132082.patch.5c87dcdc0be1@nixpkgs.nixlore.dev>
References: <132082@nixpkgs.nixlore.dev> <132082.patch.5c87dcdc0be1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132082#discussion_r683990766
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
> @@ -0,0 +1,107 @@
> [...]
> +        cfg.package
> +      ];
> +
> +      script = ''
> +        nordvpn disconnect
> +        nordvpn set technology ${cfg.connect.technology}
> +        nordvpn logout
> +        nordvpn login --username ${cfg.connect.username} --password "$(cat ${cfg.connect.passwordFile})"

Would it be possible to use `pass` instead of `cat` with bring-your-own-password-echoer? [`himalaya`](https://github.com/soywod/himalaya) does this by default where you must provide a command that will called to get the password. If not I should at least be able to use process substitution like `fish`'s `psub` or `bash`'s `<(process)`? Really what I'm trying to understand is how to store this password not in plaintext.
