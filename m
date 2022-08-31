From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.plotkicadsch: init at 0.9
Date: Wed, 31 Aug 2022 19:58:01 +0000
Message-ID: <189045.rc959973398@nixpkgs.nixlore.dev>
In-Reply-To: <189045.rc959970615@nixpkgs.nixlore.dev>
References: <189045@nixpkgs.nixlore.dev> <189045.rc959970615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189045#discussion_r959973398
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/plotkicadsch/open-process.patch b/pkgs/development/ocaml-modules/plotkicadsch/open-process.patch
> @@ -0,0 +1,19 @@
> [...]
> +index c3c7b52..4300e8f 100644
> +--- a/plotkicadsch/src/sysAbst.ml
> ++++ b/plotkicadsch/src/sysAbst.ml
> +@@ -30,9 +30,9 @@ let detect_os () : os =
> +   if Sys.win32 then Windows
> +   else if Sys.cygwin then Cygwin
> +   else
> +-    let ((in_ch, _, _) as uname) = UnixLabels.open_process_full "uname" ~env:[| |] in

@symphorien Thanks for input!

I guess your suggestion would work.
But a wrapper could be cleaner if worked.
`uname` belongs to `coreutils`.
