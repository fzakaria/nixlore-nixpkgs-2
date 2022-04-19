From: "jessestricker" <jessestricker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-vaapi-driver requires kernel modesetting
Date: Tue, 19 Apr 2022 11:13:42 +0000
Message-ID: <169245.c1102517110@nixpkgs.nixlore.dev>
In-Reply-To: <169245@nixpkgs.nixlore.dev>
References: <169245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169245#issuecomment-1102517110
X-GitHub-Login: jessestricker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main purpose of this driver is to get VAAPI working in Firefox ([source](https://github.com/elFarto/nvidia-vaapi-driver#firefox)).
In their README, they say that one also need to set some environment variables and Firefox settings for it to work.

Should we also set these environment variables by default when this driver is enabled?
- `LIBVA_DRIVER_NAME`: this is used by `libva` directly, but I am not sure if this messes with other apps using `libva`
- `MOZ_DISABLE_RDD_SANDBOX`: this is Firefox specific and could be seen as a security risk, maybe this should be set conditionally in the Firefox module when the `nvidia-vaapi-driver` is used

For the Firefox settings, currently there is no way to set them from a system configuration directly, only via home-manager.
