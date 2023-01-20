From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud25Packages.apps.recognize: init at 3.3.6
Date: Fri, 20 Jan 2023 12:49:38 +0000
Message-ID: <211631.c1398334152@nixpkgs.nixlore.dev>
In-Reply-To: <211631@nixpkgs.nixlore.dev>
References: <211631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211631#issuecomment-1398334152
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a standard way to declaratively change settings in the databse?

Are you searching for extraConfig https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/nextcloud.nix#L606-L621 ? I vaguely remember that this gets merged into the DB but I am not fully sure anymore. Maybe we can add something to overrideConfig https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/nextcloud.nix#L790 ?

I am using recognize on my nextcloud, although installed through the app store. If you have any questions feel free to ask me directly or in chat.

I have the following dirty change for the setup service to make recognize download a required library because nextcloud is somehow not getting my PATH changes.

```
      nextcloud-setup = {
        requires = [ "postgresql.service" ];
        after = [ "postgresql.service" ];
        path = config.users.users.nextcloud.packages;
        script = ''
          if [[ ! -e /var/lib/nextcloud/store-apps/recognize/node_modules/@tensorflow/tfjs-node/lib/napi-v8/tfjs_binding.node ]]; then
            if [[ -d /var/lib/nextcloud/store-apps/recognize/node_modules/ ]]; then
              cd /var/lib/nextcloud/store-apps/recognize/node_modules/
              npm rebuild @tensorflow/tfjs-node --build-addon-from-source
            fi
          fi
        '';
      }
```

I also added the following packages to the nextcloud user:

```
      nextcloud.packages = with pkgs; [
        # generate video thumbnails with preview generator
        ffmpeg_5-headless
        # required for recognize app
        nodejs-14_x # runtime and installation requirement
        nodejs-14_x.pkgs.node-pre-gyp # installation requirement
        util-linux # runtime requirement for taskset
      ];
```
