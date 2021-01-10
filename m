From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorflow_2: 2.3.2 -> 2.4.0
Date: Sun, 10 Jan 2021 10:28:44 +0000
Message-ID: <108923.rc554546162@nixpkgs.nixlore.dev>
In-Reply-To: <108923.rc554539520@nixpkgs.nixlore.dev>
References: <108923@nixpkgs.nixlore.dev> <108923.rc554539520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108923#discussion_r554546162
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flatbuffers/default.nix b/pkgs/development/python-modules/flatbuffers/default.nix
> @@ -8,6 +8,10 @@ buildPythonPackage rec {
>  
>    sourceRoot = "source/python";
>  
> +  # flatbuffers needs VERSION environment variable for setting the correct
> +  # version, otherwise it uses the current date.
> +  VERSION = "${version}";

I think it's fine to use a variable here because this also works with nix-shell than to get a build environment.
