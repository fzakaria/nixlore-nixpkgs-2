From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] logrotate service enhancements
Date: Sun, 27 Feb 2022 00:42:23 +0000
Message-ID: <159187.rc815371806@nixpkgs.nixlore.dev>
In-Reply-To: <159187.rc815369335@nixpkgs.nixlore.dev>
References: <159187@nixpkgs.nixlore.dev> <159187.rc815369335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159187#discussion_r815371806
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -1212,6 +1212,23 @@ in
> [...]
> +      "/var/log/wtmp" = mapAttrs (_: mkDefault) {
> +        frequency = "monthly";
> +        keep = 1;
> +        extraConfig = ''
> +          create 0664 root ${config.users.groups.utmp.name}
> +        '';
> +      };
> +    };

We can't (afaik) make logrotate enable depend on the presence of any path defined and make these (adding paths) depend on logrotate.enable as that'd bring a circular dependency. It could probably be possible by kludging this but the fact that logrotate is so big is a problem in itself that should be fixed, and we shouldn't use the size as a reason to disable this in my opinion. It could make sense to minimize the number of moving parts on minimal systems, but I don't think that's what you are arguing for?

logrotate itself is tiny (121kB), please see my suggestion in #162001 for mailutils so we won't bring it in needlessly and let's continue the discussion there.
This is what it looks like after moving the mailutils dependency from the package's to an optional service option:
```
$ nix path-info -rSsh ./result
/nix/store/8ckxc8biqqfdwyhr0w70jgrcb4h7a4y5-libunistring-0.9.10	   1.6M	   1.6M
/nix/store/w2id1hwv4vv7hvp4slgsyrydrjbfqdxc-libidn2-2.3.2      	 254.7K	   1.8M
/nix/store/4s21k8k7p1mfik0b33r2spq5hq7774k1-glibc-2.33-108     	  29.9M	  31.7M
/nix/store/9igigiz42g7w2i605dd5k1spxy9nkf48-attr-2.5.1         	  78.7K	  31.8M
/nix/store/1xjldbdb814annhpmcwz7h6z6y3lay15-acl-2.3.1          	 108.9K	  31.9M
/nix/store/ix20p57nyz6hdcfbnbhxwsmdh8a2r6rh-gzip-1.11          	 148.1K	  31.8M
/nix/store/zwrw0fv1n4hdk017xqxy6s80kmn6g52q-popt-1.18          	 168.7K	  31.8M
/nix/store/bifjan2fvp6k9p3jk4fyv1bykynsj623-logrotate-3.19.0   	 118.5K	  32.3M
```
