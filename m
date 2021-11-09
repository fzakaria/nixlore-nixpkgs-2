From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Kuma: init at 1.4.0 (missing components)
Date: Tue, 09 Nov 2021 20:11:06 +0000
Message-ID: <145166.rc745979584@nixpkgs.nixlore.dev>
In-Reply-To: <145166.patch.c60adb947e36@nixpkgs.nixlore.dev>
References: <145166@nixpkgs.nixlore.dev> <145166.patch.c60adb947e36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145166#discussion_r745979584
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kuma/default.nix b/pkgs/applications/networking/cluster/kuma/default.nix
> @@ -1,19 +1,41 @@
> [...]
> -  subPackages = [ "app/kumactl" ];
> +  nativeBuildInputs = (if onlyCli then [] else [ coredns ]);
> +
> +  all_components = (["kumactl"] ++ (if onlyCli then [] else components));
> +
> +  subPackages = map (p: "app/" + p) all_components;
> +
> +  postInstall = if onlyCli then "" else ''

`lib.optionalString` here
