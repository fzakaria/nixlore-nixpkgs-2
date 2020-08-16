From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: update nginx config
Date: Sun, 16 Aug 2020 12:28:52 +0000
Message-ID: <95508.c674520643@nixpkgs.nixlore.dev>
In-Reply-To: <95508@nixpkgs.nixlore.dev>
References: <95508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95508#issuecomment-674520643
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a separate app that needs to be installed. https://apps.nextcloud.com/apps/maps

I'm on 19.0.1, so pretty recent.

And as I noted in the issue this is a generic issue with apps.

```json
{
   "reqId":"rcySgiTQDl5IDxC64Oin",
   "level":3,
   "time":"2020-08-16T12:30:27+00:00",
   "remoteAddr":"80.135.0.0",
   "user":"hexa",
   "app":"lib",
   "method":"GET",
   "url":"/apps/gpxedit/",
   "message":"ResourceLocator can not find a web root (root: /var/lib/nextcloud/store-apps/gpxedit, file: css/gpxedit/fab1-14bb-Leaflet.LinearMeasurement.css?v=966826b4e0c8f3f79aed96cd8fa5a4a3, webRoot: , throw: true)",
   "userAgent":"Mozilla/5.0 (X11; Linux x86_64; rv:79.0) Gecko/20100101 Firefox/79.0",
   "version":"19.0.1.1"
}
```

The file in question is located at `/var/lib/nextcloud/data/appdata_ocrt1n1yccv6/css/gpxedit/fab1-14bb-Leaflet.LinearMeasurement.css`.

```
[root@files:/var/lib/nextcloud]# rg ocrt1n1yccv6
config/config.php
39:  'instanceid' => 'ocrt1n1yccv6',
```
