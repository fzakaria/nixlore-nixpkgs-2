From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] astc-encoder: init at 2.5
Date: Sun, 18 Apr 2021 19:37:55 +0000
Message-ID: <119018.rc615443979@nixpkgs.nixlore.dev>
In-Reply-To: <119018.patch.d94462e97be8@nixpkgs.nixlore.dev>
References: <119018@nixpkgs.nixlore.dev> <119018.patch.d94462e97be8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119018#discussion_r615443979
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/astc-encoder/default.nix b/pkgs/tools/graphics/astc-encoder/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  # Link binaries into environment and provide 'astcenc' link
> +  postInstall = ''
> +    mv $out/astcenc $out/bin
> +    ln -s $out/bin/astcenc-${mainBinary} $out/bin/astcenc
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://developer.arm.com/solutions/graphics";

I've got to wonder if the github page would be a better homepage. This page is rather broad and even then I wouldn't rely on arm to keep this url stable over any significant period of time.
