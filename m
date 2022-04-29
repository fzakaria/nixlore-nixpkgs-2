From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 1.37.116 -> 1.38.109 and fix VAAPI/Vulkan
Date: Fri, 29 Apr 2022 19:41:10 +0000
Message-ID: <170655.rc862096113@nixpkgs.nixlore.dev>
In-Reply-To: <170655.rc861893152@nixpkgs.nixlore.dev>
References: <170655@nixpkgs.nixlore.dev> <170655.rc861893152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170655#discussion_r862096113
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

Yes, if they have the same code they are also doing it in a legacy way.

> Is there any reason not to follow that?

It hides bugs. The following would be valid and always null.

```suggestion
, pulseSupport ? true, bogusPackage123 ? null
```
