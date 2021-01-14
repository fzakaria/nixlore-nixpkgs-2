From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Thu, 14 Jan 2021 08:25:56 +0000
Message-ID: <108562.rc557184823@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc554431910@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc554431910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r557184823
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/default.nix b/pkgs/development/interpreters/octave/default.nix
> @@ -1,4 +1,6 @@
> -{ stdenv
> +{ pkgs

Interesting to learn. However, `pkgs` is needed for `octavePackages` to receive their potential inputs that are not already present in Octave. For example, the `io` package requires the `nettle` library for some applications. `parallel` needs `gnutls`, which Octave does not currently have. 

Is there a better way to make sure packages get the dependencies they need (that are not also used by Octave itself)?
