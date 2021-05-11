From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: enable debugpy tests
Date: Tue, 11 May 2021 01:39:28 +0000
Message-ID: <122419.rc629789162@nixpkgs.nixlore.dev>
In-Reply-To: <122419.patch.ac4b1133ad19@nixpkgs.nixlore.dev>
References: <122419@nixpkgs.nixlore.dev> <122419.patch.ac4b1133ad19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122419#discussion_r629789162
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -225,6 +225,7 @@ in with py.pkgs; buildPythonApplication rec {
>      "conversation"
>      "counter"
>      "cover"
> +    "debugpy"

This can be conditionally added when `stdenv.hostPlatform.system` is supported by `debugpy`:
```nix
{
  componentTests = [
    ...
  ] ++ lib.optionals (builtins.any (s: s == stdenv.hostPlatform.system) debugpy.meta.platforms) [
    "debugpy"
  ];
}
```
