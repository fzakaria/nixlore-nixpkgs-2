From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: apply patch for stream component tests
Date: Mon, 08 Mar 2021 19:21:23 +0000
Message-ID: <115311.rc589684793@nixpkgs.nixlore.dev>
In-Reply-To: <115311.rc589683899@nixpkgs.nixlore.dev>
References: <115311@nixpkgs.nixlore.dev> <115311.rc589683899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115311#discussion_r589684793
X-GitHub-Login: mweinelt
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

Yep, just using our ofBorg infrastructure to test-drive the changes. Will adapt that as soon as the final commit is merged.
