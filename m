From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Mon, 23 May 2022 14:40:31 +0000
Message-ID: <120479.rc879538416@nixpkgs.nixlore.dev>
In-Reply-To: <120479.r981881259@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev> <120479.r981881259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r879538416
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/manim-community/default.nix b/pkgs/applications/video/manim-community/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +
> +  checkInputs = [
> +    ffmpeg
> +  ];
> +
> +  pythonImportsCheck = [ "manim" ];
> +
> +  meta = with lib; {

I noticed the final binary is called `manim` while `pname` is `manim-community`, that would break `nix run`. Could you add `meta.mainProgram` to fix that?
