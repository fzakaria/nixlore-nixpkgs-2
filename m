From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CudaText pkg: disable 'gtk3'
Date: Mon, 05 Apr 2021 18:21:38 +0000
Message-ID: <109361.c813556397@nixpkgs.nixlore.dev>
In-Reply-To: <109361@nixpkgs.nixlore.dev>
References: <109361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109361#issuecomment-813556397
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is nothing to disable, as far as there is no **cudatext-gtk3** package exposed in [all-packages.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L22165-L221657):
```nix
  cudatext-qt = callPackage ../applications/editors/cudatext { widgetset = "qt5"; };
  cudatext-gtk = callPackage ../applications/editors/cudatext { widgetset = "gtk2"; };
  cudatext = cudatext-qt;
```
Possibility to override widgetset to gtk3 exists for those who still wants to try gtk3. But nevertheless gtk3 is not an option available from all-packages.nix.
