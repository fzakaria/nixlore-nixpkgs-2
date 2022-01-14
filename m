From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Fri, 14 Jan 2022 15:43:39 +0000
Message-ID: <153072.rc784947362@nixpkgs.nixlore.dev>
In-Reply-To: <153072.patch.63686e66b744@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev> <153072.patch.63686e66b744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#discussion_r784947362
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/nomachine.nix b/nixos/modules/services/admin/nomachine.nix
> @@ -0,0 +1,258 @@
> [...]
> +      # This fixed the node license
> +      /etc/NX/nxserver --validatenode
> +    fi
> +
> +    # This inits the database with the localhost_4000 display entry
> +    /etc/NX/nxserver --addtoredis
> +
> +    if [ ! -f /var/lib/nxserver/etc/NX/keys/host/nx_host_rsa_key ]; then

```suggestion
    if [ ! -f /var/lib/nxserver/etc/keys/host/nx_host_rsa_key ]; then
```
