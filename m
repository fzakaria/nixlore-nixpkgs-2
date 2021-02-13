From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Sat, 13 Feb 2021 03:54:07 +0000
Message-ID: <112477.c778557834@nixpkgs.nixlore.dev>
In-Reply-To: <112477@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#issuecomment-778557834
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some more tests, here is what I found out.
- mix release.init is unecessary, no need to force people to use it.
- In order to run the release, simply setting RELEASE_TMP to a writable dir will work. (of course you will also need to set your other envirenment variable for your release).
- I kept the depsPreConfigure hook in there, just in case people actually have build time env variable dependency. Even though I can not personally think of a good reason why. I just added a recommendation in the docs.


Here are the tasks that could be improved.
- Add docs about yarn support? Maybe with yarn2nix?
- Add an exemple service file? I don't think anybody is going to run their release raw.
Here is an early draft, just putting it here for discussion
with an example service of $name
```
    users.groups.${name} = { };
    users.users.${name) = {
      description = "${name} service user";
      group = "${name}";
      isSystemUser = true;
    };
    systemd.services.${name} = {
      description = "My super service";
      wantedBy = [ "multi-user.target" ];
      after = [ "network-online.target" ];
      requires = [ "network-online.target" ];
      ExecStart = "${pkgs.${name}}/bin/${name} start";
      User = "${name}";
      Group = "${name}";
      Restart = "no";
      StateDirectory = "${name}";
      ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
      Environment = [
          "RELEASE_TMP=/private/tmp"
          "MY_VAR="MY_VAL"
      ];
    };
```
I'm not really sure what to put exactly in the ExecStart command
