From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/62] With lib is bad
Date: Sun, 30 Apr 2023 03:02:47 +0000
Message-ID: <229030.rc1181156002@nixpkgs.nixlore.dev>
In-Reply-To: <229030.rc1181149528@nixpkgs.nixlore.dev>
References: <229030@nixpkgs.nixlore.dev> <229030.rc1181149528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229030#discussion_r1181156002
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

> It is insane to write `...` instead of `...`

No, it is not.

> There is no justification to "accomodate the code for future changes".

There is. There are no qualifications for whether a module is "old enough" to need to switch from `with maintainers;` to `[ maintainers.<name> ];`.

Additionally, if your argument is that this module isn't getting more maintenance, what is the point of proactively making this change in the first place?
