From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libation: init at 11.1.0
Date: Sun, 19 Nov 2023 19:31:44 +0000
Message-ID: <252999.rc1398480738@nixpkgs.nixlore.dev>
In-Reply-To: <252999.rc1398480324@nixpkgs.nixlore.dev>
References: <252999@nixpkgs.nixlore.dev> <252999.rc1398480324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252999#discussion_r1398480738
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/libation/default.nix b/pkgs/applications/misc/libation/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
> +  '';
> +
> +  postFixup = ''
> +    cd $out/bin
> +    mv Libation libation
> +    mv LibationCli libationcli
> +    mv Hangover hangover

Seems the aarch64-darwin builder is running on a case-insensitive file system, the fix is perhaps to use an intermediate filename. If you do use that solution, note the reason why in a comment
