From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] func: init at 1.7.0
Date: Fri, 28 Oct 2022 08:27:36 +0000
Message-ID: <197996.rc1007796242@nixpkgs.nixlore.dev>
In-Reply-To: <197996.patch.51a7e74ed810@nixpkgs.nixlore.dev>
References: <197996@nixpkgs.nixlore.dev> <197996.patch.51a7e74ed810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197996#discussion_r1007796242
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/func/default.nix b/pkgs/applications/networking/cluster/func/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  };
> +
> +  vendorSha256 = null;
> +
> +  subPackages = [ "cmd/func" ];
> +
> +  ldflags = [
> +    "-X main.vers=v${version}"

Did not read the func code but you may want to add the other ldflags here per https://github.com/knative/func/blob/main/Makefile#L27, you could put date as unix epoch and for hash maybe unknown
