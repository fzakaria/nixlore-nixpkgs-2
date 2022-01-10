From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorflow-datasets: init at 4.4.0
Date: Mon, 10 Jan 2022 01:07:03 +0000
Message-ID: <154117.rc780856704@nixpkgs.nixlore.dev>
In-Reply-To: <154117.rc780832428@nixpkgs.nixlore.dev>
References: <154117@nixpkgs.nixlore.dev> <154117.rc780832428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154117#discussion_r780856704
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow-datasets/corruptions.patch b/pkgs/development/python-modules/tensorflow-datasets/corruptions.patch
> @@ -0,0 +1,22 @@
> [...]
> + 
> + # /////////////// Corruption Helpers ///////////////
> +@@ -675,7 +675,7 @@ def spatter(x, severity=1):
> +     #     ker = np.array([[-1,-2,-3],[-2,0,0],[-3,0,1]], dtype=np.float32)
> +     #     ker -= np.mean(ker)
> +     ker = np.array([[-2, -1, 0], [-1, 1, 1], [0, 1, 2]])
> +-    dist = cv2.filter2D(dist, cv2.CVX_8U, ker)
> ++    dist = cv2.filter2D(dist, cv2.CV_8U, ker)

hmm weird is there an upstream issue for this?
