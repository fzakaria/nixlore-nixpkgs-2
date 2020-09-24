From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] verilog: cleanup & test
Date: Thu, 24 Sep 2020 03:59:13 +0000
Message-ID: <97613.rc494023998@nixpkgs.nixlore.dev>
In-Reply-To: <97613.patch.ba886f7b1a7f@nixpkgs.nixlore.dev>
References: <97613@nixpkgs.nixlore.dev> <97613.patch.ba886f7b1a7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97613#discussion_r494023998
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/verilog/default.nix b/pkgs/applications/science/electronics/verilog/default.nix
> @@ -29,11 +34,32 @@ stdenv.mkDerivation rec {
> [...]
> +  '';
> +
>    meta = with stdenv.lib; {
>      description = "Icarus Verilog compiler";
> -    repositories.git = "https://github.com/steveicarus/iverilog.git";
>      homepage = "http://iverilog.icarus.com/";
> -    license = licenses.lgpl21;
> +    license = licenses.lgpl21Plus;

```suggestion
    license = with licenses; [ gpl2Plus lgpl21Plus ] ;
```
I found only one mention of LGPL in tgt-vlog95/logic_lpm.c used for auto-generated files. The iverilog itself seems to be GPL2+.
