From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtctl: init at 0.52.0
Date: Fri, 06 May 2022 23:12:03 +0000
Message-ID: <171734.rc867261209@nixpkgs.nixlore.dev>
In-Reply-To: <171734.rc867001954@nixpkgs.nixlore.dev>
References: <171734@nixpkgs.nixlore.dev> <171734.rc867001954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171734#discussion_r867261209
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/kubevirt/virtctl.nix b/pkgs/tools/virtualization/kubevirt/virtctl.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  ldflags = let
> +    gitCommit = "836afc8c556206fc7715615ddb6516d76f4240db";
> +  in [
> +    "-X kubevirt.io/client-go/version.gitCommit=${gitCommit}"
> +    "-X kubevirt.io/client-go/version.gitTreeState=clean"
> +    "-X kubevirt.io/client-go/version.gitVersion=v${version}"
> +  ];

> It's not consistent with the officially released precompiled binary by KubeVirt. Should I apply this change anyway?

Fine for me, I don't really care about the commit personally.
