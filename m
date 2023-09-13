From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublime4: 4143 -> 4152; sublime4-dev: 4150 -> 4155
Date: Wed, 13 Sep 2023 20:52:52 +0000
Message-ID: <254560.rc1325067181@nixpkgs.nixlore.dev>
In-Reply-To: <254560.patch.c45505950a24@nixpkgs.nixlore.dev>
References: <254560@nixpkgs.nixlore.dev> <254560.patch.c45505950a24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254560#discussion_r1325067181
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/sublime/4/common.nix b/pkgs/applications/editors/sublime/4/common.nix
> @@ -9,9 +9,10 @@
>  let
>    pnameBase = "sublimetext4";
>    packageAttribute = "sublime4${lib.optionalString dev "-dev"}";
> -  binaries = [ "sublime_text" "plugin_host-3.3" "plugin_host-3.8" "crash_reporter" ];
> +  binaries = [ "sublime_text" "plugin_host-3.3" "plugin_host-3.8" crashHandlerBinary ];
>    primaryBinary = "sublime_text";
>    primaryBinaryAliases = [ "subl" "sublime" "sublime4" ];
> +  crashHandlerBinary = if dev then "crash_handler" else "crash_reporter";

It would be best to use `lib.versionAtLeast buildVersion "…"` to allow for bisecting and newer stable versions switching to it as well.
