From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slackcat: init at 1.6
Date: Sun, 29 Nov 2020 01:07:57 +0000
Message-ID: <96222.rc532126369@nixpkgs.nixlore.dev>
In-Reply-To: <96222.patch.661129cb45da@nixpkgs.nixlore.dev>
References: <96222@nixpkgs.nixlore.dev> <96222.patch.661129cb45da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96222#discussion_r532126369
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/slackcat/default.nix b/pkgs/tools/networking/slackcat/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  version = "1.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "bcicen";
> +    repo = "${pname}";
> +    rev = "v${version}";
> +    sha256 = "1ha9b2dffpxqs159ldqdh1aibn3316xab19vdn2yjgk8r508wm31";
> +  };

I noticed they have a go.mod https://github.com/bcicen/slackcat/blob/0b70f6e0ab9c41e4782bfbe74e934ddb49d520b8/go.mod, do you mind trying to do a `buildGoModule` instead? package is deprecated
