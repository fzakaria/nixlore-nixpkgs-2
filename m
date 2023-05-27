From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] etcd: use etcd_3_5, etcd_3_3: mark vulnerable to CVE-2023-32082
Date: Sat, 27 May 2023 10:14:57 +0000
Message-ID: <233678.rc1207851740@nixpkgs.nixlore.dev>
In-Reply-To: <233678.patch.866e5729de7d@nixpkgs.nixlore.dev>
References: <233678@nixpkgs.nixlore.dev> <233678.patch.866e5729de7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233678#discussion_r1207851740
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/etcd-cluster.nix b/nixos/tests/etcd-cluster.nix
> @@ -86,14 +86,16 @@ import ./make-test-python.nix ({ pkgs, ... } : let
> [...]
> +      ETCD_CA_FILE = "${ca_pem}";
> +      ETCDCTL_ENDPOINTS = "https://127.0.0.1:2379";
>      };
>  
>      networking.firewall.allowedTCPPorts = [ 2380 ];
>    };
> +
> +  etcdctl_cli = "etcdctl --cacert=${ca_pem} --cert=${etcd_cert} --key=${etcd_key}";

Please use env vars for this.
