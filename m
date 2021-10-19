From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swtpm: ensure tests run
Date: Tue, 19 Oct 2021 15:55:01 +0000
Message-ID: <138034.rc732016970@nixpkgs.nixlore.dev>
In-Reply-To: <138034.rc711611807@nixpkgs.nixlore.dev>
References: <138034@nixpkgs.nixlore.dev> <138034.rc711611807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138034#discussion_r732016970
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/swtpm/default.nix b/pkgs/tools/security/swtpm/default.nix
> @@ -21,17 +24,17 @@ stdenv.mkDerivation rec {
> [...]
>  
>    nativeBuildInputs = [
>      pkg-config unixtools.netstat expect socat
>      perl # for pod2man
>      autoreconfHook
> +
> +    # tests
> +    python3 which

still this does not compile with doCheck=false because checkInputs are not added in this case. So the patch is needed.
