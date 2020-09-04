From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slackcat: init at 1.6
Date: Fri, 04 Sep 2020 22:33:50 +0000
Message-ID: <96222.rc483869280@nixpkgs.nixlore.dev>
In-Reply-To: <96222.patch.661129cb45da@nixpkgs.nixlore.dev>
References: <96222@nixpkgs.nixlore.dev> <96222.patch.661129cb45da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96222#discussion_r483869280
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/slackcat/default.nix b/pkgs/tools/networking/slackcat/default.nix
> @@ -0,0 +1,14 @@
> [...]
> +  version = "1.6";
> +  goPackagePath = "github.com/bcicen/slackcat";
> +  src = fetchFromGitHub {
> +    owner = "bcicen";
> +    repo = "slackcat";
> +    rev = "v$version";
> +    sha256 = "1ha9b2dffpxqs159ldqdh1aibn3316xab19vdn2yjgk8r508wm31";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "bcicen";
    repo = "${pname}";
    rev = "v${version}";
    sha256 = "1ha9b2dffpxqs159ldqdh1aibn3316xab19vdn2yjgk8r508wm31";
  };
```
