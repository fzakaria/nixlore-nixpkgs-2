From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cloud-init: 0.7.9 -> 20.2 (python3!)
Date: Tue, 18 Aug 2020 10:58:01 +0000
Message-ID: <95746.rc472092304@nixpkgs.nixlore.dev>
In-Reply-To: <95746.patch.831067656061@nixpkgs.nixlore.dev>
References: <95746@nixpkgs.nixlore.dev> <95746.patch.831067656061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95746#discussion_r472092304
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/cloud-init/default.nix b/pkgs/tools/virtualization/cloud-init/default.nix
> @@ -1,40 +1,83 @@
> [...]
> +  makeWrapperArgs = [
> +    "--prefix PATH : ${lib.makeBinPath [
> +      dmidecode cloud-utils.guest
> +    ]}/bin"
> +  ];
>  
> -  checkInputs = with pythonPackages; [ contextlib2 httpretty mock unittest2 ];
> +  disabledTests = [

Almost all tests are running!
