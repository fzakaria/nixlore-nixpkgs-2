From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: 1.1.0-alpha.11 -> 1.1.0-alpha.12
Date: Sat, 06 May 2023 01:22:31 +0000
Message-ID: <230235.rc1186576048@nixpkgs.nixlore.dev>
In-Reply-To: <230235.patch.1d28fa036a86@nixpkgs.nixlore.dev>
References: <230235@nixpkgs.nixlore.dev> <230235.patch.1d28fa036a86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230235#discussion_r1186576048
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/kanidm/default.nix b/pkgs/servers/kanidm/default.nix
> @@ -40,12 +40,12 @@ rustPlatform.buildRustPackage rec {
>        format = (formats.toml { }).generate "${KANIDM_BUILD_PROFILE}.toml";
>        profile = {
>          web_ui_pkg_path = "@web_ui_pkg_path@";
> -        cpu_flags = if stdenv.isx86_64 then "x86_64_v1" else "none";
> +        cpu_flags = if stdenv.isx86_64 then "x86_64_v3" else "none";

x86_64_v1 doesn't seem to be available anymore, so I have changed it to v3. I couldn't find much documentation about what this versioning means. Does anyone have an idea?
