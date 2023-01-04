From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.orange3: init at 3.34.0
Date: Wed, 04 Jan 2023 15:58:42 +0000
Message-ID: <208939.rc1061635597@nixpkgs.nixlore.dev>
In-Reply-To: <208939.patch.75003dcb45a2@nixpkgs.nixlore.dev>
References: <208939@nixpkgs.nixlore.dev> <208939.patch.75003dcb45a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208939#discussion_r1061635597
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anyqt/default.nix b/pkgs/development/python-modules/anyqt/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  version = "0.2.0";
> +
> +  disabled = pythonOlder "3.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "ales-erjavec";
> +    repo = "${pname}";
> +    rev = "${version}";

Helps with bulk updates as sometimes there is a confusion between branches and tags.

```suggestion
    rev = "refs/tags/${version}";
```
