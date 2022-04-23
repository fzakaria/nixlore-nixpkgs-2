From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add albumentations, qudida, grad-cam, and ttach
Date: Sat, 23 Apr 2022 03:17:31 +0000
Message-ID: <165715.rc856835935@nixpkgs.nixlore.dev>
In-Reply-To: <165715.patch.0a59b1591ec8@nixpkgs.nixlore.dev>
References: <165715@nixpkgs.nixlore.dev> <165715.patch.0a59b1591ec8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165715#discussion_r856835935
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/grad-cam/default.nix b/pkgs/development/python-modules/grad-cam/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    opencv3
> +  ];
> +  ## opencv-python is how grad-cam prefers to get opencv, we use opencv3 instead above
> +  postPatch = ''
> +    substituteInPlace requirements.txt --replace "opencv-python" ""
> +  '';
> +
> +  pythonImportsCheck = [ "pytorch_grad_cam" ];

Consider checking other imports e.g. `pytorch_grad_cam.utils.image`.
