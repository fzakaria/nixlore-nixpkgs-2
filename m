From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad-autoscaler: init at 0.3.3
Date: Fri, 25 Jun 2021 17:01:32 +0000
Message-ID: <128117.rc658911715@nixpkgs.nixlore.dev>
In-Reply-To: <128117.patch.b432c3ca0db8@nixpkgs.nixlore.dev>
References: <128117@nixpkgs.nixlore.dev> <128117.patch.b432c3ca0db8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128117#discussion_r658911715
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nomad-autoscaler/default.nix b/pkgs/applications/networking/cluster/nomad-autoscaler/default.nix
> @@ -0,0 +1,112 @@
> [...]
> +      for plugin in bin/plugins/*; do
> +        remove-references-to -t ${go} "$plugin"
> +        cp "$plugin" $out/share/
> +      done
> +
> +      # populate the outputs as individual plugins
> +      # can't think of a more generic way to handle this
> +      # bash doesn't allow for dashes '-' to be in a variable name

you can maybe use `__structuredAttrs = true;` to put them into a bash assoc array
