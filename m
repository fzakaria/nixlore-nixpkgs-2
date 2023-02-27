From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rbspy: 0.15.0 -> 0.16.0
Date: Mon, 27 Feb 2023 00:36:53 +0000
Message-ID: <218150.rc1118184985@nixpkgs.nixlore.dev>
In-Reply-To: <218150.patch.4c6a35989ac7@nixpkgs.nixlore.dev>
References: <218150@nixpkgs.nixlore.dev> <218150.patch.4c6a35989ac7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218150#discussion_r1118184985
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rbspy/default.nix b/pkgs/development/tools/rbspy/default.nix
> @@ -25,17 +28,28 @@ rustPlatform.buildRustPackage rec {
> [...]
> -      --replace 'fn test_sample_subprocesses(' '#[ignore] fn test_sample_subprocesses('
> -    substituteInPlace src/core/ruby_spy.rs \
> -      --replace 'fn test_get_trace(' '#[ignore] fn test_get_trace(' \
> -      --replace 'fn test_get_trace_when_process_has_exited(' '#[ignore] fn test_get_trace_when_process_has_exited('
> +      --replace /usr/bin/which '${which}/bin/which'
>    '';
>  
> +  checkFlags = [

TIL
