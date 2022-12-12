From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portmaster: init at 1.0.0
Date: Mon, 12 Dec 2022 08:11:12 +0000
Message-ID: <203020.rc1045509393@nixpkgs.nixlore.dev>
In-Reply-To: <203020.rc1045500531@nixpkgs.nixlore.dev>
References: <203020@nixpkgs.nixlore.dev> <203020.rc1045500531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203020#discussion_r1045509393
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/portmaster/default.nix b/pkgs/applications/networking/portmaster/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-Uw4sc6zxEkQGznjrtKnBM4Xq6segj1cjHRwAHkRLYcs=";
> +  };
> +
> +  vendorHash = "sha256-RQSArURloe8mVud5t1lgzYX8HePEloq1lKxZxQrl4C0=";
> +
> +  doCheck = false;

(comment added) integration tests require root access:
```
iptables_test.go:18: failed to get chains of table filter: running [/nix/store/fvc2p72bc9h2zgr7g6mvwv3xai71ca03-iptables-1.8.8/bin/iptables -t filter -S --wait]: exit status 4: iptables v1.8.8 (nf_tables): Could not fetch rule set generation id: Permission denied (you must be root)
```
