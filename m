From: "GirardR1006" <GirardR1006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocaml-protoc-plugin: init at 4.3.1
Date: Wed, 16 Aug 2023 16:08:19 +0000
Message-ID: <248155.rc1296138634@nixpkgs.nixlore.dev>
In-Reply-To: <248155.rc1291129152@nixpkgs.nixlore.dev>
References: <248155@nixpkgs.nixlore.dev> <248155.rc1291129152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248155#discussion_r1296138634
X-GitHub-Login: GirardR1006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-protoc-plugin/default.nix b/pkgs/development/ocaml-modules/ocaml-protoc-plugin/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +buildDunePackage rec {
> +  pname = "ocaml-protoc-plugin";
> +  version = "4.3.1";
> +
> +  duneVersion = "3";
> +
> +  minimalOcamlVersion = "4.13";
> +

This is an interesting point (which was potentially developed elsewhere). I care about reproducibility, which is what dragged me to Nix in the first place. I had several experiences with Python packages (outside of Nix) that were underspecified, thus leading to painful hours of trying to figure out which dependency set and Python version would be suitable.
Default values are default until they change, I think. As I cannot be sure that dune 4 will not have breaking changes, I'd rather keep this here.

Of course, if this is considered ill-practice in Nix packaging, I'll remove those fields; but it would mean that my idea of "build reproducibility" may need to be updated :)

On a side note, I used the [nixpkgs manual](https://nixos.org/manual/nixpkgs/unstable/#sec-language-ocaml-packaging) for the `minimalOcamlVersion` attribute name. If it is no more used or needed, I can update the manual to remove that mention, if you can point me to a rationale on why it is not used anymore :)
