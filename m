From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtcqs: init at 0.6.2
Date: Wed, 20 Nov 2024 16:52:18 +0000
Message-ID: <260371.rc1850674972@nixpkgs.nixlore.dev>
In-Reply-To: <260371.rc1849800041@nixpkgs.nixlore.dev>
References: <260371@nixpkgs.nixlore.dev> <260371.rc1849800041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260371#discussion_r1850674972
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtcqs/package.nix b/pkgs/by-name/rt/rtcqs/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-DfeV9kGhdMf6hZ1iNJ0L3HUn7m8c1gRK5cjtJNUAvJI=";
> +  };
> +
> +  build-system = with python3.pkgs; [ setuptools ];
> +  dependencies = with python3.pkgs; [
> +    tkinter
> +    pysimplegui

I suppose you can restore the package (`git revert 04926621bbe0ce44d0d410115eaf7aac5f952270`), then revert the upgrade to version 5 too. I don't think there were any concerns with version 4.X of the package.

Would be best to add an update scripts that does not update to version 5.
