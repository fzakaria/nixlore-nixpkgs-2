From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: add vagrant-aws plugin
Date: Wed, 31 Jan 2024 20:41:04 +0000
Message-ID: <144799.rc1473438150@nixpkgs.nixlore.dev>
In-Reply-To: <144799.patch.1bec56c0f3df@nixpkgs.nixlore.dev>
References: <144799@nixpkgs.nixlore.dev> <144799.patch.1bec56c0f3df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144799#discussion_r1473438150
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vagrant/default.nix b/pkgs/development/tools/vagrant/default.nix
> @@ -88,7 +92,14 @@ in buildRubyGem rec {
> [...]
>    '' +
>    lib.optionalString withLibvirt ''
> -    substitute ${./vagrant-libvirt.json.in} $out/vagrant-plugins/plugins.d/vagrant-libvirt.json \
> +    substitute ${./vagrant-plugin.json.in} $out/vagrant-plugins/plugins.d/vagrant-libvirt.json \
> +      --subst-var-by pname libvirt \
> +      --subst-var-by ruby_version ${ruby.version} \
> +      --subst-var-by vagrant_version ${version}
> +  '' +

Can you create a small helper. I consider adding vagrant-sshfs and reuse that code.
