From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-backgroundremoval: reinit at 0.5.16
Date: Tue, 04 Apr 2023 18:44:29 +0000
Message-ID: <224180.rc1157635785@nixpkgs.nixlore.dev>
In-Reply-To: <224180.patch.d763075d5e57@nixpkgs.nixlore.dev>
References: <224180@nixpkgs.nixlore.dev> <224180.patch.d763075d5e57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224180#discussion_r1157635785
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "royshil";
> +    repo = "obs-backgroundremoval";
> +    rev = "v${version}";
> +    hash = "sha256-E+pm/Ma6dZTYlX3DpB49ynTETsRS2TBqgHSCijl/Txc=";
> +  };
> +
> +  nativeBuildInputs = [ cmake git ];

```suggestion
  nativeBuildInputs = [ cmake ];
```
git isn't required to build this plugin (and the fetchFromGitHub result doesn't contain any git metadata anyway)
