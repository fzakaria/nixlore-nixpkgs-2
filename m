From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 1.37.116 -> 1.38.109 and fix VAAPI/Vulkan
Date: Fri, 29 Apr 2022 15:03:49 +0000
Message-ID: <170655.rc861893152@nixpkgs.nixlore.dev>
In-Reply-To: <170655.patch.0c5dc9c01ac7@nixpkgs.nixlore.dev>
References: <170655@nixpkgs.nixlore.dev> <170655.patch.0c5dc9c01ac7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170655#discussion_r861893152
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
> @@ -41,63 +40,61 @@
> [...]
> +, snappy
> +, libopus
> +
> +# command line arguments which are always set e.g "--disable-gpu"
>  , commandLineArgs ? ""
> +
> +# Necessary for USB audio devices.
> +, pulseSupport ? true, libpulseaudio ? null

```suggestion
, pulseSupport ? true, libpulseaudio
```
That is never null unless you overwrite it to null which is unsupported.
