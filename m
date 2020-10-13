From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xtuner: init at 1.0
Date: Tue, 13 Oct 2020 16:37:49 +0000
Message-ID: <100405.rc504100069@nixpkgs.nixlore.dev>
In-Reply-To: <100405.patch.e37ee61a68d1@nixpkgs.nixlore.dev>
References: <100405@nixpkgs.nixlore.dev> <100405.patch.e37ee61a68d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100405#discussion_r504100069
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/xtuner/default.nix b/pkgs/applications/audio/xtuner/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/brummer10/XTuner";
> +    description = "Tuner for Jack Audio Connection Kit";
> +    license = licenses.gpl2;

gpl2 is deprecated. According to the newest GNU guidelines, the projects need to be more explicit in this sense.

Please, verify if the upstream project uses "gpl2Only" (the license is not to be automatically upgraded) or "gpl2Plus" (the famous "or any posterior version"). You can search the source code or ask them directly.

[ Indeed they use the gpl2Plus version:

https://github.com/brummer10/XTuner/blob/48a11b30f471b59adfd2a36cd13eb7eefde2545c/src/tuner.cc#L5 ]
