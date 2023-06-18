From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] github-copilot-intellij-agent: init at 1.2.8.2631
Date: Sun, 18 Jun 2023 23:22:21 +0000
Message-ID: <201518.rc1233404234@nixpkgs.nixlore.dev>
In-Reply-To: <201518.patch.de7d05b9f6c9@nixpkgs.nixlore.dev>
References: <201518@nixpkgs.nixlore.dev> <201518.patch.de7d05b9f6c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201518#discussion_r1233404234
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/github-copilot-intellij-agent/default.nix b/pkgs/development/tools/github-copilot-intellij-agent/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    patchelf --set-rpath ${libPath} ${binaryLocation}
> +    chmod +x ${binaryLocation}
> +
> +    new_size=$(stat --printf=%s ${binaryLocation})
> +
> +    var_skip=20
> +    var_select=22
> +    shift_by=$(expr $new_size - $orig_size)

I expect this to potential break with an update. Am I correct in that?
