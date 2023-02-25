From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: photoprism: thinks assests location is read-only filesystem
Date: Sat, 25 Feb 2023 17:11:06 +0000
Message-ID: <218061.c1445161311@nixpkgs.nixlore.dev>
In-Reply-To: <218061@nixpkgs.nixlore.dev>
References: <218061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218061#issuecomment-1445161311
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I was able to fix most of the things. However still can't get it to run properly:

```
    # Photoprism
    services.photoprism = {
        enable = true;
        settings = {
            PHOTOPRISM_ADMIN_USER = "admin";
            PHOTOPRISM_ADMIN_PASSWORD = "xxx";
            PHOTOPRISM_DEFAULT_LOCALE = "en";
            PHOTOPRISM_DATABASE_DRIVER = "mysql";
            PHOTOPRISM_DATABASE_NAME = "photoprism";
            PHOTOPRISM_DATABASE_SERVER = "/run/mysqld/mysqld.sock";
            PHOTOPRISM_DATABASE_USER = "photoprism";
            PHOTOPRISM_SITE_URL = "http://sub.domain.tld:2342";
        };
        port = 2342;
        originalsPath = "/data/photoprism";
        address = "localhost";
    };

    # Enable nginx
    services.nginx = {
        enable = true;
        recommendedTlsSettings = true;
        recommendedOptimisation = true;
        recommendedGzipSettings = true;
        recommendedProxySettings = true;
        clientMaxBodySize = "500m";
        virtualHosts."sub.domain.tld" = {
            forceSSL = true;
            sslCertificate = "/data/ssl/https-cert.pem";
            sslCertificateKey = "/data/ssl/https-key.pem";
            http2 = true;
            locations."/" = {
                proxyPass = "http://127.0.0.1:2342";
                extraConfig = ''
                    proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
                    proxy_buffering off;
                    proxy_http_version 1.1;
                    proxy_set_header Upgrade $http_upgrade;
                    proxy_set_header Connection "upgrade";
                '';
            };
        };
    };

    # MySQL
    services.mysql = {
        enable = true;
        dataDir = "/data/mysql";
        package = pkgs.mariadb;
        ensureDatabases = [ "photoprism" ];
        ensureUsers = [ {
            name = "photoprism";
            ensurePermissions = {
                "photoprism.*" = "ALL PRIVILEGES";
            };
        } ];
    };
```

With this, photoprism runs nicely, websockets from nginx to photoprism also works and it uses mariadb as backend. Couldn't get it to work with sqlite.

However I still can't upload anything because it keeps complainging about the `originalsPath`:

```
Feb 25 18:06:47 dns photoprism-start[1753]: 2023-02-25 18:06:47.244588: I tensorflow/cc/saved_model/reader.cc:31] Reading SavedModel from: /nix/store/8icxb6iy5xx0pxvap7gamdp6jzkk05jd-photoprism-221118-e58fee0fb/share/photoprism/nsfw
Feb 25 18:06:47 dns photoprism-start[1753]: 2023-02-25 18:06:47.275476: I tensorflow/cc/saved_model/reader.cc:54] Reading meta graph with tags { serve }
Feb 25 18:06:47 dns photoprism-start[1753]: 2023-02-25 18:06:47.298521: I tensorflow/core/platform/cpu_feature_guard.cc:142] Your CPU supports instructions that this TensorFlow binary was not compiled to use: SSE4.1 SSE4.2 AVX AVX2
Feb 25 18:06:47 dns photoprism-start[1753]: 2023-02-25 18:06:47.368260: I tensorflow/cc/saved_model/loader.cc:202] Restoring SavedModel bundle.
Feb 25 18:06:48 dns photoprism-start[1753]: 2023-02-25 18:06:48.131627: I tensorflow/cc/saved_model/loader.cc:311] SavedModel load for tags { serve }; Status: success. Took 887388 microseconds.
Feb 25 18:06:48 dns photoprism-start[1753]: time="2023-02-25T18:06:48+01:00" level=info msg="nsfw: loading labels from labels.txt"
Feb 25 18:06:48 dns photoprism-start[1753]: time="2023-02-25T18:06:48+01:00" level=info msg="1 files uploaded in 1 s"
Feb 25 18:06:48 dns photoprism-start[1753]: time="2023-02-25T18:06:48+01:00" level=info msg="processing upload..."
Feb 25 18:06:48 dns photoprism-start[1753]: time="2023-02-25T18:06:48+01:00" level=info msg="classify: loading nasnet"
Feb 25 18:06:48 dns photoprism-start[1753]: 2023-02-25 18:06:48.926523: I tensorflow/cc/saved_model/reader.cc:31] Reading SavedModel from: /nix/store/8icxb6iy5xx0pxvap7gamdp6jzkk05jd-photoprism-221118-e58fee0fb/share/photoprism/nasnet
Feb 25 18:06:49 dns photoprism-start[1753]: 2023-02-25 18:06:49.445677: I tensorflow/cc/saved_model/reader.cc:54] Reading meta graph with tags { photoprism }
Feb 25 18:06:50 dns photoprism-start[1753]: 2023-02-25 18:06:50.640208: I tensorflow/cc/saved_model/loader.cc:202] Restoring SavedModel bundle.
Feb 25 18:06:54 dns photoprism-start[1753]: 2023-02-25 18:06:54.599362: I tensorflow/cc/saved_model/loader.cc:311] SavedModel load for tags { photoprism }; Status: success. Took 5672843 microseconds.
Feb 25 18:06:55 dns photoprism-start[1753]: time="2023-02-25T18:06:55+01:00" level=info msg="classify: loading labels from labels.txt"
Feb 25 18:06:55 dns photoprism-start[1753]: time="2023-02-25T18:06:55+01:00" level=info msg="import: found no .ppignore file"
Feb 25 18:06:55 dns photoprism-start[1753]: time="2023-02-25T18:06:55+01:00" level=info msg="import: added folder /var/lib/photoprism/users/urqn81c18l2y5ks1/upload/sessdgqupwadnc5v9s"
Feb 25 18:06:55 dns photoprism-start[1753]: time="2023-02-25T18:06:55+01:00" level=info msg="media: IMG_20230205_135937[1].jpg was taken at 2023-02-05 12:59:37 +0000 UTC (meta)"
Feb 25 18:06:55 dns photoprism-start[1753]: time="2023-02-25T18:06:55+01:00" level=error msg="import: failed creating folder for IMG_20230205_135937[1].jpg (mkdir /data/Pictures/2023: read-only file system)"
Feb 25 18:06:55 dns photoprism-start[1753]: time="2023-02-25T18:06:55+01:00" level=info msg="import: moving main jpg file IMG_20230205_135937[1].jpg to 2023/02/20230205_125937_B6B2A015.jpg"
Feb 25 18:06:55 dns photoprism-start[1753]: time="2023-02-25T18:06:55+01:00" level=warning msg="import: failed moving file to 2023/02/20230205_125937_B6B2A015.jpg, is another import running at the same time?"
Feb 25 18:06:55 dns photoprism-start[1753]: time="2023-02-25T18:06:55+01:00" level=error msg="import: no such file or directory in 2023/02/20230205_125937_B6B2A015.jpg"
Feb 25 18:06:55 dns photoprism-start[1753]: time="2023-02-25T18:06:55+01:00" level=info msg="upload: imported 2 files"
Feb 25 18:06:55 dns photoprism-start[1753]: time="2023-02-25T18:06:55+01:00" level=info msg="upload has been processed"
```

It complains again about read-only filesystem.

```
[root@dns:/data]# ls -al
total 45
drwxr-xr-x  9 root        root         9 Feb 25 17:02 .
drwxr-xr-x 17 root        root        17 Feb 25 18:05 ..
drwxr-xr-x  3 adguardhome adguardhome  4 Feb 25 18:05 AdGuardHome
drwx------  7 mysql       mysql       17 Feb 25 18:05 mysql
drwxr-xr-x  9 photoprism  photoprism  12 Feb 25 18:06 photoprism
drwxrwxrwx  2 photoprism  photoprism   2 Feb 25 11:07 Pictures
drwx------  2 root        root         2 Feb 24 18:03 private
drwx------  2 root        root         6 Feb 24 17:26 ssh
drwxr-xr-x  2 root        root         5 Feb 25 17:02 ssl
```

I tried with the same bind trick as for the `photoprism.StoragePath`. Creating a folder in `/data/Pictures` then bind it to `/var/lib/private/Pictures` and also tried to bind it to `/var/lib/Pictures`. No luck with either of them.
