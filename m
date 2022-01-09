From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorflow-datasets: init at 4.4.0
Date: Sun, 09 Jan 2022 21:58:07 +0000
Message-ID: <154117.rc780836839@nixpkgs.nixlore.dev>
In-Reply-To: <154117.rc780832428@nixpkgs.nixlore.dev>
References: <154117@nixpkgs.nixlore.dev> <154117.rc780832428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154117#discussion_r780836839
X-GitHub-Login: ndl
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

I don't believe there's `CVX_8U` data type in OpenCV, this looks like a typo. The test fails without this patch due to `CVX_8U` not found but succeeds once fixed as above.
