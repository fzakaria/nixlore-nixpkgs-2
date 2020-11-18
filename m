From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kenlm: init at unstable-2020-11-14
Date: Wed, 18 Nov 2020 00:18:51 +0000
Message-ID: <103858.rc525611605@nixpkgs.nixlore.dev>
In-Reply-To: <103858.patch.9e5bf5765ed7@nixpkgs.nixlore.dev>
References: <103858@nixpkgs.nixlore.dev> <103858.patch.9e5bf5765ed7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103858#discussion_r525611605
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/kenlm/default.nix b/pkgs/tools/text/kenlm/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "kenlm";
> +  version = "unstable-2020-11-03";
> +  name = "${pname}-${version}";
> +
> +  src = fetchFromGitHub {
> +    owner = "kpu";
> +    repo = "${pname}";

String interpolation is not required here.
```suggestion
    repo = pname;
```
(IMO just using  `repo = "kenlm";` looks cleaner, but that's just preference)
