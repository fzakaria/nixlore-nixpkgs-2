From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/62] With lib is bad
Date: Sun, 30 Apr 2023 01:31:58 +0000
Message-ID: <229030.rc1181149528@nixpkgs.nixlore.dev>
In-Reply-To: <229030.patch.f872db7aed7b@nixpkgs.nixlore.dev>
References: <229030@nixpkgs.nixlore.dev> <229030.patch.f872db7aed7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229030#discussion_r1181149528
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ulogd.nix b/nixos/tests/ulogd.nix
> @@ -1,9 +1,7 @@
>  import ./make-test-python.nix ({ pkgs, lib, ... }: {
>    name = "ulogd";
>  
> -  meta = with lib; {
> -    maintainers = with maintainers; [ p-h ];
> -  };
> +  meta.maintainers = [ lib.maintainers.p-h ];

that's one use case of `with`  that I think makes sense, the scope is small enough imo
