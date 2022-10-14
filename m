From: "Icy-Thought" <Icy-Thought@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galaxy-buds-client: init at 4.5.2
Date: Fri, 14 Oct 2022 16:17:01 +0000
Message-ID: <195991.rc995927754@nixpkgs.nixlore.dev>
In-Reply-To: <195991.rc995895180@nixpkgs.nixlore.dev>
References: <195991@nixpkgs.nixlore.dev> <195991.rc995895180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195991#discussion_r995927754
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/galaxybudsclient/default.nix b/pkgs/applications/audio/galaxybudsclient/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  nativeBuildInputs = [ autoPatchelfHook ];
> +
> +  buildInputs = [
> +    stdenv.cc.cc.lib
> +    fontconfig
> +  ];
> +
> +  runtimeDeps = [

After resolving the issues `nix-build` had complained about, I found out what packages were missing by simply:
1. Running the `./result/bin/GalaxyBudsClient` 
2. `nix-locate lib/missing-lib --top-level`
    a. Example: `nix-locate lib/libICE.so.6 --top-level`
4. Append the missing runtime dependencies to the appropriate section in `default.nix`
