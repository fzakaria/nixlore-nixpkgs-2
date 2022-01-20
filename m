From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshportal: init at 1.18.5
Date: Thu, 20 Jan 2022 02:06:21 +0000
Message-ID: <154324.rc788292490@nixpkgs.nixlore.dev>
In-Reply-To: <154324.patch.20c764c2f85a@nixpkgs.nixlore.dev>
References: <154324@nixpkgs.nixlore.dev> <154324.patch.20c764c2f85a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154324#discussion_r788292490
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sshportal/default.nix b/pkgs/servers/sshportal/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "moul";
> +    repo = "sshportal";
> +    rev = "v${version}";
> +    sha256 = "1d9zws7b6ng23vyk8di5jmnbsxz7kaj4z8wz43wkwr6b65c2h0bf";
> +  };
> +
> +  ldflags = [ "-X main.GitTag=${version}" "-X main.GitSha=${version}" ];

```suggestion
  ldflags = [ "-X main.GitTag=${version}" "-X main.GitSha=${version}" "-s" "-w" ];
```
