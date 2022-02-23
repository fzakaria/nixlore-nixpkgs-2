From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signify: allow cross-compilation
Date: Wed, 23 Feb 2022 05:03:00 +0000
Message-ID: <161176.rc812561675@nixpkgs.nixlore.dev>
In-Reply-To: <161176.rc812505117@nixpkgs.nixlore.dev>
References: <161176@nixpkgs.nixlore.dev> <161176.rc812505117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161176#discussion_r812561675
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/signify/default.nix b/pkgs/tools/security/signify/default.nix
> @@ -16,6 +16,10 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ pkg-config ];
>    buildInputs = [ libbsd ];
>  
> +  preBuild = lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) ''
> +    substituteInPlace Makefile --replace 'shell pkg-config' 'shell ${stdenv.hostPlatform.config}-pkg-config'
> +  '';
> +

make the changes locally
then make a commit containing them
then run `git rebase -i HEAD~2` and change the latest commit to `fixup` instead of `pick` 
then save and force push

or

to apply the code review click the "commit suggestion" button and it should show this
![image](https://user-images.githubusercontent.com/56650223/155264239-a3194133-56cd-4689-a073-ea0eddf1e7e2.png)

if you can apply it then git pull and fixup it into the first commit
