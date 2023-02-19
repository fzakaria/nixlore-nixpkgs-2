From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/paperless: download NLTK data
Date: Sun, 19 Feb 2023 22:47:56 +0000
Message-ID: <215750.rc1111336827@nixpkgs.nixlore.dev>
In-Reply-To: <215750.patch.ebdfdae156da@nixpkgs.nixlore.dev>
References: <215750@nixpkgs.nixlore.dev> <215750.patch.ebdfdae156da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215750#discussion_r1111336827
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -291,6 +295,72 @@ in
> [...]
> +    # have any restrictions when they are prefixed with '+' (theoretically), we
> +    # can put as many restrictions as possible on this service.
> +    systemd.services.paperless-download-nltk-data = {
> +      wantedBy = [ "paperless-scheduler.service" ];
> +      before = [ "paperless-scheduler.service" ];
> +      script = let pythonWithNltk = pkg.python.withPackages (ps: [ ps.nltk ]); in
> +        ''
> +          test -d "${nltkDir}" || mkdir "${nltkDir}"

```suggestion
          mkdir -p "${nltkDir}"
```

Should accomplish the same, albeit simpler?
