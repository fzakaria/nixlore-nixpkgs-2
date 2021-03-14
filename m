From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pika-backup: init at 0.2.1
Date: Sun, 14 Mar 2021 14:37:08 +0000
Message-ID: <115573.rc593910329@nixpkgs.nixlore.dev>
In-Reply-To: <115573.rc590622619@nixpkgs.nixlore.dev>
References: <115573@nixpkgs.nixlore.dev> <115573.rc590622619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115573#discussion_r593910329
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/pika-backup/default.nix b/pkgs/applications/backup/pika-backup/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  };
> +
> +  patches = [
> +    (substituteAll {
> +      src = ./borg-path.patch;
> +      borg = "${borgbackup}/bin/borg";
> +    })
> +  ];

On the other hand, they are much easier to manage – you can simply apply them to the source code using `git apply` and then re-generate them using `git diff`. Manual substitute is more laborious and thus more prone to mistakes.
