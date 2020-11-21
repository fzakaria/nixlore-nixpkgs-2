From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb2: init at v2.0.2
Date: Sat, 21 Nov 2020 22:33:31 +0000
Message-ID: <104484.rc528250973@nixpkgs.nixlore.dev>
In-Reply-To: <104484.rc528204391@nixpkgs.nixlore.dev>
References: <104484@nixpkgs.nixlore.dev> <104484.rc528204391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104484#discussion_r528250973
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/influxdb2/default.nix b/pkgs/servers/nosql/influxdb2/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +  libflux_version = "0.95.0";
> +
> +  src = fetchFromGitHub {
> +    rev = "v${version}";
> +    owner = "influxdata";
> +    repo = "influxdb";
> +    sha256 = "1vv0f5zpxl7s6rsadhsj25zxk04m7a0jzghrbzynjv7xv7ml90r7";
> +    # The build process requires `git rev-parse HEAD` to work, so we

Do we have access to $rev? The source checkout was based on a tag, but we need to embed the corresponding commit hash. Does fetchFromGitHub do magic to make the rev available to us?
