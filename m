From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hddfancontrol: init at 1.5.1 (plus nixos module)
Date: Wed, 23 Aug 2023 17:29:15 +0000
Message-ID: <239801.rc1303334869@nixpkgs.nixlore.dev>
In-Reply-To: <239801.patch.8deb8a1fcf0c@nixpkgs.nixlore.dev>
References: <239801@nixpkgs.nixlore.dev> <239801.patch.8deb8a1fcf0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239801#discussion_r1303334869
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/hddfancontrol/default.nix b/pkgs/tools/system/hddfancontrol/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +        --replace /usr/bin/hddfancontrol $out/bin/hddfancontrol
> +    sed -i -e '/EnvironmentFile=.*/d' $out/etc/systemd/system/hddfancontrol.service
> +  '';
> +
> +  meta = with lib; {
> +    description = "Dynamically control fan speed according to hard drive temperature on Linux";
> +    homepage = "https://github.com/desbma/hddfancontrol";
> +    license = licenses.gpl3;

`gpl3Only` and `gpl3Plus` should be used. https://github.com/NixOS/nixpkgs/blob/ff67dad5711efe6daf0b1a0038b17093617ae502/lib/licenses.nix#L1156

https://www.gnu.org/licenses/identify-licenses-clearly.html
