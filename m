From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kinect-audio-setup: init at 0.5
Date: Thu, 08 Jul 2021 21:12:06 +0000
Message-ID: <121881.rc666521678@nixpkgs.nixlore.dev>
In-Reply-To: <121881.patch.100a01c27277@nixpkgs.nixlore.dev>
References: <121881@nixpkgs.nixlore.dev> <121881.patch.100a01c27277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121881#discussion_r666521678
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kinect-audio-setup/default.nix b/pkgs/os-specific/linux/kinect-audio-setup/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  firmwareUrl = "https://download.microsoft.com/download/F/9/9/F99791F2-D5BE-478A-B77A-830AD14950C3/KinectSDK-v1.0-beta2-x86.msi";
> +  # The original URL "https://research.microsoft.com/en-us/um/legal/kinectsdk-tou_noncommercial.htm"
> +  # redirects to the following url:
> +  licenseUrl = "https://www.microsoft.com/en-us/legal/terms-of-use";
> +in
> +stdenv.mkDerivation rec {
> +  pname = "kinect-audio-setup";
> +  version = "0.5";

```suggestion
  # On update: Make sure that the `firmwareURL` is still in sync with upstream.
  # If the project structure hasn't changed you can find the URL in the
  # `kinect_fetch_fw` file in the project source.
  version = "0.5";
```

In case there is another update in the future.
