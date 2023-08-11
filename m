From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuked-md: init at 1.2
Date: Fri, 11 Aug 2023 12:08:12 +0000
Message-ID: <248513.rc1291263152@nixpkgs.nixlore.dev>
In-Reply-To: <248513.rc1291227161@nixpkgs.nixlore.dev>
References: <248513@nixpkgs.nixlore.dev> <248513.rc1291227161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248513#discussion_r1291263152
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/nuked-md/default.nix b/pkgs/applications/emulators/nuked-md/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +  passthru = {
> +    updateScript = gitUpdater {
> +      rev-prefix = "v";
> +    };
> +  };
> +
> +  meta = with lib; {

I see that there is https://github.com/NixOS/nixpkgs/issues/208242. 100% on board with you w/r/t purging blanket `with lib;` at the start of files. But [like](https://github.com/NixOS/nixpkgs/issues/208242#issuecomment-1381792638) [others](https://github.com/NixOS/nixpkgs/issues/208242#issuecomment-1407431344) in the thread, I do not agree with it being a problem inside `meta`. I'd prefer there to be some greater consensus on this first.
