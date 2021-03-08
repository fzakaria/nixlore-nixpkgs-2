From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: apply patch for stream component tests
Date: Mon, 08 Mar 2021 19:20:01 +0000
Message-ID: <115311.rc589683899@nixpkgs.nixlore.dev>
In-Reply-To: <115311.patch.4bd09f9889a5@nixpkgs.nixlore.dev>
References: <115311@nixpkgs.nixlore.dev> <115311.patch.4bd09f9889a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115311#discussion_r589683899
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -84,7 +89,13 @@ in with py.pkgs; buildPythonApplication rec {
>    };
>  
>    # leave this in, so users don't have to constantly update their downstream patch handling
> -  patches = [];
> +  patches = [
> +    (fetchpatch {
> +      #  Add timeouts in stream tests to prevent possible hangs
> +      url = "https://github.com/home-assistant/core/pull/47638.patch";

```suggestion
      url = "https://github.com/home-assistant/core/commit/740edbb653a16f01c0cf9ed309492663266e9c6a.patch";
```
