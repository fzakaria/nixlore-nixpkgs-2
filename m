From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] invidious: unstable-2023-06-06 -> unstable-2023-08-07
Date: Wed, 09 Aug 2023 13:56:18 +0000
Message-ID: <246447.rc1288525390@nixpkgs.nixlore.dev>
In-Reply-To: <246447.rc1285271418@nixpkgs.nixlore.dev>
References: <246447@nixpkgs.nixlore.dev> <246447.rc1285271418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246447#discussion_r1288525390
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/invidious.nix b/nixos/tests/invidious.nix
> @@ -8,6 +8,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
>    nodes.machine = { config, lib, pkgs, ... }: {
>      services.invidious = {
>        enable = true;
> +      settings.hmac_key = "required-key";

Any thoughts on how to add an hmac default without also breaking existing nixos module configs? Mine looks like this today:

```nix
invidious = {
  enable = true;
  package = unstable.invidious; # unstable-2023-07-05, already requires hmac_key
  settings = {
    # many things that are not hmac_key
  };
  extraSettingsFile = "/etc/invidious/config.yml"; # contains hmac_key
};
```

Obviously I can switch to doing whatever myself, but without checking extraSettingsFile for hmac_key's presence I'm not sure how you avoid stepping on toes for current users of unstable. Also not sure how big a concern it should be relative to friendliness to new people adding for the first time.
