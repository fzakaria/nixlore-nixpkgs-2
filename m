From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vdirsyncer: deprecate vdirsyncerStable
Date: Sun, 08 Nov 2020 10:44:35 +0000
Message-ID: <103073.rc519344973@nixpkgs.nixlore.dev>
In-Reply-To: <103073.patch.879bd1a17479@nixpkgs.nixlore.dev>
References: <103073@nixpkgs.nixlore.dev> <103073.patch.879bd1a17479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103073#discussion_r519344973
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -643,6 +643,7 @@ mapAliases ({
>    v8_3_16_14 = throw "v8_3_16_14 was removed in 2019-11-01: no longer referenced by other packages";
>    valadoc = throw "valadoc was deprecated on 2019-10-10: valadoc was merged into vala 0.38";
>    vamp = { vampSDK = vamp-plugin-sdk; }; # added 2020-03-26
> +  vdirsyncerStable  = throw "vdirsyncerStable is not supported anymore. Use vdirsyncer instead. For more info, see: https://github.com/NixOS/nixpkgs/issues/103026#issuecomment-723428168";

```suggestion
  vdirsyncerStable  = vdirsyncer; # added 2020-11-08, see https://github.com/NixOS/nixpkgs/issues/103026#issuecomment-723428168
```

This really shouldn't throw, that makes it hard to have the same configuration for master and stable.
