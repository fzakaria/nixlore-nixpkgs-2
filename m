From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zimfw: init at 1.11.0
Date: Tue, 10 Jan 2023 19:38:01 +0000
Message-ID: <208919.rc1066234321@nixpkgs.nixlore.dev>
In-Reply-To: <208919.patch.288a8815e07e@nixpkgs.nixlore.dev>
References: <208919@nixpkgs.nixlore.dev> <208919.patch.288a8815e07e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208919#discussion_r1066234321
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zimfw/default.nix b/pkgs/shells/zsh/zimfw/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "zimfw";
> +  version = "v1.11.0";
> +  src = fetchFromGitHub {
> +    owner = "zimfw";
> +    repo = pname;
> +    rev = version;

```suggestion
  pname = "zimfw";
  version = "1.11.0";
  src = fetchFromGitHub {
    owner = "zimfw";
    repo = "zimfw";
    rev = "v${version}";
```

Using `repo = pname` is now discouraged afaik and the version should be just the version number without the prefix
