From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox: fix crash, enable debug symbols and clean up
Date: Sat, 20 Nov 2021 22:12:03 +0000
Message-ID: <146784.rc753720210@nixpkgs.nixlore.dev>
In-Reply-To: <146784.patch.8a2be27251d9@nixpkgs.nixlore.dev>
References: <146784@nixpkgs.nixlore.dev> <146784.patch.8a2be27251d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146784#discussion_r753720210
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -322,6 +321,42 @@ buildStdenv.mkDerivation ({
>      gappsWrapperArgs+=(--argv0 "$out/bin/.${binaryName}-wrapped")
>    '';
>  
> +  # FIXME: The separateDebugInfo hook skips artifacts whose Build ID's length is not 40.
> +  # But we got 16-length Build ID here. Override it to make it work.

I see no reason to spell "build" in "build ID" with a capital "B". The referenced PR #146275 also has it in lowercase.
```suggestion
  # FIXME: The separateDebugInfo hook skips artifacts whose build ID's length is not 40.
  # But we got 16-length build ID here. Override it to make it work.
```
