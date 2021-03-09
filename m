From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cjdns-tools: init at 21.1
Date: Tue, 09 Mar 2021 06:32:47 +0000
Message-ID: <115459.rc589976292@nixpkgs.nixlore.dev>
In-Reply-To: <115459.rc589856252@nixpkgs.nixlore.dev>
References: <115459@nixpkgs.nixlore.dev> <115459.rc589856252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115459#discussion_r589976292
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/cjdns-tools/default.nix b/pkgs/tools/admin/cjdns-tools/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  nativeBuildInputs = [
> +    makeWrapper
> +  ];
> +
> +  buildPhase = ''
> +    patchShebangs tools
> +
> +    sed -e "s|'password': 'NONE'|'password': Fs.readFileSync('/etc/cjdns.keys').toString().split('\\\\n').map(v => v.split('=')).filter(v => v[0] === 'CJDNS_ADMIN_PASSWORD').map(v => v[1])[0]|g" \

not sure - sed doesn't like multiline
