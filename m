From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgnord: Dynamic configuration path
Date: Sat, 18 Nov 2023 22:09:06 +0000
Message-ID: <246942.rc1398278228@nixpkgs.nixlore.dev>
In-Reply-To: <246942.patch.2ecd7a834c67@nixpkgs.nixlore.dev>
References: <246942@nixpkgs.nixlore.dev> <246942.patch.2ecd7a834c67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246942#discussion_r1398278228
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/wgnord/default.nix b/pkgs/applications/networking/wgnord/default.nix
> @@ -24,6 +24,7 @@ resholve.mkDerivation rec {
>  
>    postPatch = ''
>      substituteInPlace wgnord \
> +      --replace 'conf_dir=/var/lib/wgnord' "conf_dir=$out/share" \
>        --replace '$conf_dir/countries.txt' "$out/share/countries.txt" \
>        --replace '$conf_dir/countries_iso31662.txt' "$out/share/countries_iso31662.txt"

`	/nix/store/9c5qm297qnvwcf7j0gm01qrslbiqz8rs-gnused-4.9/bin/sed -e "s|PRIVKEY|$privkey|" -e "s|SERVER_PUBKEY|$server_pubkey|" -e "s|SERVER_IP|$server_ip|" $conf_dir/template.conf > "$out_file"`

```suggestion
      --replace '$conf_dir/countries_iso31662.txt' "$out/share/countries_iso31662.txt" \
      --replace '$conf_dir/template.conf' "$out/share/template.conf"
```

`install -Dm 644 template.conf -t $out/share/` should be added to installPhase
