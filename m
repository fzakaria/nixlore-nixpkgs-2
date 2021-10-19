From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Common lisp update
Date: Tue, 19 Oct 2021 14:32:49 +0000
Message-ID: <142209.rc731933503@nixpkgs.nixlore.dev>
In-Reply-To: <142209.rc731858792@nixpkgs.nixlore.dev>
References: <142209@nixpkgs.nixlore.dev> <142209.rc731858792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142209#discussion_r731933503
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/lisp-packages.nix b/pkgs/development/lisp-modules/lisp-packages.nix
> @@ -205,5 +205,47 @@ let lispPackages = rec {
> [...]
> +    baseName = "mgl";
> +    version = "2021-10-07";
> +    description = "MGL is a machine learning library for backpropagation neural networks, boltzmann machines, gaussian processes and more";
> +    deps = with pkgs.lispPackages; [
> +      alexandria closer-mop array-operations lla cl-reexport mgl-mat mgl-pax
> +      named-readtables pythonic-string-reader
> +    ];
> +    src = {

I pushed a fix to the syntax error on `mgl`. The failing `lispPackages` builds are now `iolib`, `dbus`, `nyxt`, and `mgl.` I'll troubleshoot when I have a chance and meanwhile the log is at https://gist.github.com/lukego/195feb701abe5996441119149f6cc01b.
