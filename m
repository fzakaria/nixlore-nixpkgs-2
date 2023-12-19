From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.mediapipe: init at 0.9.2.1
Date: Tue, 19 Dec 2023 13:01:31 +0000
Message-ID: <225901.rc1431375295@nixpkgs.nixlore.dev>
In-Reply-To: <225901.patch.a6255246bef2@nixpkgs.nixlore.dev>
References: <225901@nixpkgs.nixlore.dev> <225901.patch.a6255246bef2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225901#discussion_r1431375295
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mediapipe/default.nix b/pkgs/development/python-modules/mediapipe/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "mediapipe";
> +  version = "0.9.2.1";
> +  disabled = pythonOlder "3.8" || pythonAtLeast "3.11";
> +  format = "wheel";
> +
> +  poseHeavy = fetchurl {
> +    url = "https://storage.googleapis.com/mediapipe-assets/pose_landmark_heavy.tflite";

We should probably upload this to web.archive.org just to be safe
