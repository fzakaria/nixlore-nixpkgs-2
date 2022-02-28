From: "rileyinman" <rileyinman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyripper: 0.6.2 -> 0.8.0rc3
Date: Mon, 28 Feb 2022 20:54:54 +0000
Message-ID: <161591.rc816242862@nixpkgs.nixlore.dev>
In-Reply-To: <161591.rc815990696@nixpkgs.nixlore.dev>
References: <161591@nixpkgs.nixlore.dev> <161591.rc815990696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161591#discussion_r816242862
X-GitHub-Login: rileyinman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/rubyripper/default.nix b/pkgs/applications/audio/rubyripper/default.nix
> @@ -1,26 +1,37 @@
> [...]
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/rrip_cli \
> +      --prefix PATH : ${lib.makeBinPath [ cddiscid cdparanoia ruby ]}
>    '';
>  
> -  meta = with lib; {
> +  meta = {

Fixed, thank you!
