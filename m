From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubemq: init kubemq-community at 2.2.12 and kubemqctl at 3.5.1
Date: Fri, 11 Mar 2022 11:06:38 +0000
Message-ID: <163657.rc824613260@nixpkgs.nixlore.dev>
In-Reply-To: <163657.patch.cfa288b486ba@nixpkgs.nixlore.dev>
References: <163657@nixpkgs.nixlore.dev> <163657.patch.cfa288b486ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163657#discussion_r824613260
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/kubemq-community/default.nix b/pkgs/servers/kubemq-community/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "06n3avcqknqzf9y03xqcsg36pwcha29j2psp9xsnir7hrx66zww8";
> +  };
> +
> +  CGO_ENABLED=0;
> +  LDFLAGS="-w -s -X main.version=${version}";
> +
> +  doCheck=false;  # grpc tests are flaky

```suggestion
  CGO_ENABLED = 0;
  ldflags = [ "-w" "-s" "-X main.version=${version}" ];

  doCheck = false;  # grpc tests are flaky
```
