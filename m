From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nextcloud: add option to set datadir and extensions
Date: Sun, 02 May 2021 17:52:22 +0000
Message-ID: <119638.r649937029@nixpkgs.nixlore.dev>
In-Reply-To: <119638@nixpkgs.nixlore.dev>
References: <119638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119638#pullrequestreview-649937029
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes look mostly good, just a few notes below.

Regarding the implementation itself, I'm afraid I misunderstood how to use this. I just wrote a VM expression like this:

``` nix
{
  nextcloud = { lib, pkgs, config, ... }: {
    networking.firewall.allowedTCPPorts = [ 80 ];
    services.nextcloud = {
      enable = true;
      hostName = "nextcloud";
      config.adminpass = "foobar";
      datadir = "/var/lib/nextcloud";
      extraApps.maps = pkgs.fetchNextcloudApp rec {
        name = "maps";
        version = "0.1.8";
        url = "https://github.com/nextcloud/maps/releases/download/v${version}/maps-${version}.tar.gz";
        sha256 = "d7ffb425fa0f11d2c3b7cad857eca258c94d635d77663fe524a6e6bff5416c41";
      };
    };
  };
}
```

(I built it via `NIX_PATH=nixpkgs=$(pwd) nixos-build-vms vm.nix` and then ran `QEMU_NET_OPTS="hostfwd=tcp::8080-:80" ./result/bin/nixos-run-vms` to access it in my browser on `localhost:8080`).

From what I've seen, this should make the Maps app available when I login, correct? Unfortunately the top-menu only gives me Files/Folders/Activity, but no Maps. To be sure, I tried to enable it in the administrator panel. When I hit `Enable` for the (now-available) Maps app, I get the error `The "unique" column option is not supported.`. In the logs, the following message appears:

```
nextcloud # [   91.528339] Nextcloud[907]: {"reqId":"OYqtGMnPVHwRZRwJKLT9","level":3,"time":"2021-05-02T17:42:04+00:00","remoteAddr":"10.0.2.2","user":"root","app":"settings","method":"POST","url":"/settings/apps/enable","message":"{\"Exception\":\"Doctrine\\\\DBAL\\\\Schema\\\\Exception\\\\UnknownColumnOption\",\"Message\":\"The \\\"unique\\\" column option is not supported.\",\"Code\":0,\"Trace\":[{\"file\":\"/nix/store/kk42k7xk0mc4d42z2j0hy2c3s035kgf7-nextcloud-21.0.1/3rdparty/doctrine/dbal/src/Schema/Column.php\",\"line\":84,\"function\":\"new\",\"class\":\"Doctrine\\\\DBAL\\\\Schema\\\\Exception\\\\UnknownColumnOption\",\"type\":\"::\"},{\"file\":\"/nix/store/kk42k7xk0mc4d42z2j0hy2c3s035kgf7-nextcloud-21.0.1/3rdparty/doctrine/dbal/src/Schema/Column.php\",\"line\":68,\"function\":\"setOptions\",\"class\":\"Doctrine\\\\DBAL\\\\Schema\\\\Column\",\"type\":\"->\"},{\"file\":\"/nix/store/kk42k7xk0mc4d42z2j0hy2c3s035kgf7-nextcloud-21.0.1/3rdparty/doctrine/dbal/src/Schema/Table.php\",\"line\":355,\"function\":\"__construct\",\"class\":\"Doctrine\\\\DBAL\\\\Schema\\\\Column\",\"type\":\"->\"},{\"file\":\"/nix/store/firwnx70whrqfycdn92iiks5pm428qac-nc-app-maps/lib/Migration/Version000009Date20190625000800.php\",\"line\":43,\"function\":\"addColumn\",\"class\":\"Doctrine\\\\DBAL\\\\Schema\\\\Table\",\"type\":\"->\"},{\"file\":\"/nix/store/kk42k7xk0mc4d42z2j0hy2c3s035kgf7-nextcloud-21.0.1/lib/private/DB/MigrationService.php\",\"line\":455,\"function\":\"changeSchema\",\"class\":\"OCA\\\\Maps\\\\Migration\\\\Version000009Date20190625000800\",\"type\":\"->\"},{\"file\":\"/nix/store/kk42k7xk0mc4d42z2j0hy2c3s035kgf7-nextcloud-21.0.1/lib/private/DB/MigrationService.php\",\"line\":418,\"function\":\"migrateSchemaOnly\",\"class\":\"OC\\\\DB\\\\MigrationService\",\"type\":\"->\"},{\"file\":\"/nix/store/kk42k7xk0mc4d42z2j0hy2c3s035kgf7-nextcloud-21.0.1/lib/private/Installer.php\",\"line\":163,\"function\":\"migrate\",\"class\":\"OC\\\\DB\\\\MigrationService\",\"type\":\"->\"},{\"file\":\"/nix/store/kk42k7xk0mc4d42z2j0hy2c3s035kgf7-nextcloud-21.0.1/apps/settings/lib/Controller/AppSettingsController.php\",\"line\":448,\"function\":\"installApp\",\"class\":\"OC\\\\Installer\",\"type\":\"->\"},{\"file\":\"/nix/store/kk42k7xk0mc4d42z2j0hy2c3s035kgf7-nextcloud-21.0.1/lib/private/AppFramework/Http/Dispatcher.php\",\"line\":218,\"function\":\"enableApps\",\"class\":\"OCA\\\\Settings\\\\Controller\\\\AppSettingsController\",\"type\":\"->\"},{\"file\":\"/nix/store/kk42k7xk0mc4d42z2j0hy2c3s035kgf7-nextcloud-21.0.1/lib/private/AppFramework/Http/Dispatcher.php\",\"line\":127,\"function\":\"executeController\",\"class\":\"OC\\\\AppFramework\\\\Http\\\\Dispatcher\",\"type\":\"->\"},{\"file\":\"/nix/store/kk42k7xk0mc4d42z2j0hy2c3s035kgf7-nextcloud-21.0.1/lib/private/AppFramework/App.php\",\"line\":157,\"function\":\"dispatch\",\"class\":\"OC\\\\AppFramework\\\\Http\\\\Dispatcher\",\"type\":\"->\"},{\"file\":\"/nix/store/kk42k7xk0mc4d42z2j0hy2c3s035kgf7-nextcloud-21.0.1/lib/private/Route/Router.php\",\"line\":302,\"function\":\"main\",\"class\":\"OC\\\\AppFramework\\\\App\",\"type\":\"::\"},{\"file\":\"/nix/store/kk42k7xk0mc4d42z2j0hy2c3s035kgf7-nextcloud-21.0.1/lib/base.php\",\"line\":993,\"function\":\"match\",\"class\":\"OC\\\\Route\\\\Router\",\"type\":\"->\"},{\"file\":\"/nix/store/kk42k7xk0mc4d42z2j0hy2c3s035kgf7-nextcloud-21.0.1/index.php\",\"line\":37,\"function\":\"handleRequest\",\"class\":\"OC\",\"type\":\"::\"}],\"File\":\"/nix/store/kk42k7xk0mc4d42z2j0hy2c3s035kgf7-nextcloud-21.0.1/3rdparty/doctrine/dbal/src/Schema/Exception/UnknownColumnOption.php\",\"Line\":18,\"CustomMessage\":\"--\"}","userAgent":"Mozilla/5.0 (X11; Linux x86_64; rv:88.0) Gecko/20100101 Firefox/88.0","version":"21.0.1.1"}
```

Now I'm wondering, did I do anything wrong here?

Last but not least, we should document this new feature in `nixos/modules/services/web-apps/nextcloud.xml`. I know a lot of people don't like docbook, so as soon as everything else is done, I can take care of this as well :)
