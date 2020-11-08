From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] macdylibbundler: Should propagate dependency on otool
Date: Sun, 08 Nov 2020 22:13:01 +0000
Message-ID: <103163.rc519484409@nixpkgs.nixlore.dev>
In-Reply-To: <103163.rc519484116@nixpkgs.nixlore.dev>
References: <103163@nixpkgs.nixlore.dev> <103163.rc519484116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103163#discussion_r519484409
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/macdylibbundler/default.nix b/pkgs/development/tools/misc/macdylibbundler/default.nix
> @@ -11,6 +11,9 @@ stdenv.mkDerivation {
>      sha256 = "149p3dcnap4hs3nhq5rfvr3m70rrb5hbr5xkj1h0gsfp0d7gvxnj";
>    };
>  
> +  # at run-time, macdylibbundler wants otool to be on the PATH
> +  propagatedBuildInputs = [ cctools ];

If that’s idiomatic, then yes, sounds good as well!

I am not sure I can prepare (and test) that patch, though, since I don't have access to a mac machine myself (but I don’t expect anyone else to care enough about this to do it for me, of course.)
