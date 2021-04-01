From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moodle-dl: init module
Date: Thu, 01 Apr 2021 13:40:47 +0000
Message-ID: <118192.rc605666877@nixpkgs.nixlore.dev>
In-Reply-To: <118192.rc605635377@nixpkgs.nixlore.dev>
References: <118192@nixpkgs.nixlore.dev> <118192.rc605635377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118192#discussion_r605666877
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/moodle-dl.nix b/nixos/modules/services/networking/moodle-dl.nix
> @@ -0,0 +1,63 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +
> +    users.extraUsers.moodle = {
> +      isNormalUser = false;
> +      home = cfg.directory;
> +      createHome = true;

Pardon my silly typo! I missed a pretty critical part! I have updated the example. The snippet of code will create `/var/lib/moodle-dl` **if** (and only if) the sysadmin leaves `directory` as the default value. Additional to this you could adjust the `description` of the `directory` option to something like this:

```
The directory moodle-dl should download course files to. If left
as the default value this directory will automatically be created before
moodle-dl runs, otherwise the sysadmin is responsible for ensuring
the directory exists with appropriate ownership and permissions.
```
