From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todo: init at 2.4
Date: Wed, 23 Mar 2022 23:28:00 +0000
Message-ID: <164045.rc833799920@nixpkgs.nixlore.dev>
In-Reply-To: <164045.patch.89534942b4c0@nixpkgs.nixlore.dev>
References: <164045@nixpkgs.nixlore.dev> <164045.patch.89534942b4c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164045#discussion_r833799920
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/todo/default.nix b/pkgs/tools/misc/todo/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "todo";
> +  version = "2.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "sioodmy";
> +    repo = pname;
> +    rev = "${version}";

For the sake of readability I think its a bit nicer not to use `pname` here. That would also avoid unnecessarily depending on it which isnt a huge deal but we might as well. Also, since `rev` is already a string we dont need to interpolate it.

```suggestion
    repo = "todo";
    rev = version;
```
