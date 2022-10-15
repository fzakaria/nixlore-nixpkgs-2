From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nusmv: init at 2.6.0
Date: Sat, 15 Oct 2022 00:54:00 +0000
Message-ID: <195226.rc996229908@nixpkgs.nixlore.dev>
In-Reply-To: <195226.patch.9310061a5bfb@nixpkgs.nixlore.dev>
References: <195226@nixpkgs.nixlore.dev> <195226.patch.9310061a5bfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195226#discussion_r996229908
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/nusmv/default.nix b/pkgs/applications/science/logic/nusmv/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A new symbolic model checker for the analysis of synchronous finite-state and infinite-state systems";
> +    homepage = "https://nuxmv.fbk.eu/pmwiki.php";
> +    maintainers = with maintainers; [ mgttlinger ];
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    platforms = platforms.linux;

Last fixup: if the binary file you are packaging here is for Linux Intel 64 bits, then you should edit this line:

```suggestion
    platforms = [ "x86_64-linux" ];
```
