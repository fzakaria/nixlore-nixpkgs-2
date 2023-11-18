From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgnord: Dynamic configuration path
Date: Sat, 18 Nov 2023 22:14:48 +0000
Message-ID: <246942.rc1398278781@nixpkgs.nixlore.dev>
In-Reply-To: <246942.patch.2ecd7a834c67@nixpkgs.nixlore.dev>
References: <246942@nixpkgs.nixlore.dev> <246942.patch.2ecd7a834c67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246942#discussion_r1398278781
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

These interact with user written files or write files

```
	privkey="$(/nix/store/bpjd8324a6qj34zxhn5asgvi8bpm9bb2-jq-1.7-bin/bin/jq -j '.nordlynx_private_key' $conf_dir/credentials.json)"
```

```
	query "https://$host/v1/users/services/credentials" -H "Content-Type: application/json" -H "Authorization: Basic $auth_token" > $conf_dir/credentials.json
```

```
		longitude="$(/nix/store/bpjd8324a6qj34zxhn5asgvi8bpm9bb2-jq-1.7-bin/bin/jq -er '.longitude' $conf_dir/coords.json)"
		latitude="$(/nix/store/bpjd8324a6qj34zxhn5asgvi8bpm9bb2-jq-1.7-bin/bin/jq -er '.latitude' $conf_dir/coords.json)"
```

`conf_dir` should be kept as is and the template file location changed, that way users can still configure with `/var/lib/wgnord`
