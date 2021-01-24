From: "dguenther" <dguenther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 3.6.0 -> 3.8.0
Date: Sun, 24 Jan 2021 05:13:49 +0000
Message-ID: <110652.rc563239097@nixpkgs.nixlore.dev>
In-Reply-To: <110652.rc563226113@nixpkgs.nixlore.dev>
References: <110652@nixpkgs.nixlore.dev> <110652.rc563226113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110652#discussion_r563239097
X-GitHub-Login: dguenther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/code-server/default.nix b/pkgs/servers/code-server/default.nix
> @@ -98,17 +102,16 @@ in stdenv.mkDerivation rec {
> [...]
>        | xargs sed -i 's/yarn install/yarn install --offline/g'
>  
> +    substituteInPlace ci/dev/postinstall.sh \
> +      --replace 'yarn' 'yarn --ignore-scripts'
> +
>      # remove download of coder-cloud agent
> -    sed -i ':a;N;$!ba;s/OS=.*agent//' ci/build/npm-postinstall.sh
> +    sed -i ':a;N;$!ba;s/\n  OS=.*work"\n  fi\n//' ci/build/npm-postinstall.sh

👍 I'll add a patch for this
