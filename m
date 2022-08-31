From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.plotkicadsch: init at 0.9
Date: Wed, 31 Aug 2022 00:40:57 +0000
Message-ID: <189045.rc959043057@nixpkgs.nixlore.dev>
In-Reply-To: <189045@nixpkgs.nixlore.dev>
References: <189045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189045#discussion_r959043057
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/plotkicadsch/open-process.patch b/pkgs/development/ocaml-modules/plotkicadsch/open-process.patch
> @@ -0,0 +1,19 @@
> [...]
> +   if Sys.win32 then Windows
> +   else if Sys.cygwin then Cygwin
> +   else
> +-    let ((in_ch, _, _) as uname) = UnixLabels.open_process_full "uname" ~env:[| |] in
> ++    let ((in_ch, _) as uname) = UnixLabels.open_process "uname" in
> +     let os = input_line in_ch in
> +-    ignore (UnixLabels.close_process_full uname) ;
> ++    ignore (UnixLabels.close_process uname) ;

I noticed that on NixOS, the upstream code does not work whether I am installing this package via opam or Nix.

I'm not sure if my patch is actually safe though.
