From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec: init at 1.4.2
Date: Thu, 01 Dec 2022 12:01:45 +0000
Message-ID: <203794.rc1037026932@nixpkgs.nixlore.dev>
In-Reply-To: <203794.patch.3f20add24fe6@nixpkgs.nixlore.dev>
References: <203794@nixpkgs.nixlore.dev> <203794.patch.3f20add24fe6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203794#discussion_r1037026932
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/crowdsec/default.nix b/pkgs/tools/security/crowdsec/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/crowdsecurity/crowdsec/pkg/cwversion.Version=v${version}"
> +    "-X github.com/crowdsecurity/crowdsec/pkg/cwversion.BuildDate=1970-01-01_00:00:00"
> +  ];
> +
> +  postBuild = "mv $GOPATH/bin/{crowdsec-cli,cscli}";

This should ideally be multi line
