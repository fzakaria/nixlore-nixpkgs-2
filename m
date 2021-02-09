From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [20.09] firejail: 0.9.62 -> 0.9.64.4
Date: Tue, 09 Feb 2021 22:38:12 +0000
Message-ID: <112537.rc573298402@nixpkgs.nixlore.dev>
In-Reply-To: <112537.patch.d3ad86322e95@nixpkgs.nixlore.dev>
References: <112537@nixpkgs.nixlore.dev> <112537.patch.d3ad86322e95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112537#discussion_r573298402
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firejail/default.nix b/pkgs/os-specific/linux/firejail/default.nix
> @@ -1,36 +1,19 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "netblue30";
> +    repo = "firejail";
> +    rev = version;
> +    sha256 = "sha256-q/XL8cznHlUXdubUEptEAVma1jRUqFb5XcLAV0RVCzs=";
>    };
>  
> +  buildInputs = [ which ];

not really relevant for a backport, but more correct. Unless it's linking against which...
```suggestion
  nativeBuildInputs = [ which ];
```
