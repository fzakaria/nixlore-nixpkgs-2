From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_4: disable install check on aarch64-darwin
Date: Fri, 12 Nov 2021 10:29:23 +0000
Message-ID: <145588.rc748141182@nixpkgs.nixlore.dev>
In-Reply-To: <145588.rc748124452@nixpkgs.nixlore.dev>
References: <145588@nixpkgs.nixlore.dev> <145588.rc748124452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145588#discussion_r748141182
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_4/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_4/default.nix
> @@ -617,7 +617,7 @@ stdenv.mkDerivation rec {
>        ./bazel_src/output/bazel-complete.fish
>    '';
>  
> -  doInstallCheck = true;
> +  doInstallCheck = stdenv.hostPlatform.system != "aarch64-darwin";

Good point, @uri-canva do you want to add it?
