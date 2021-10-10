From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFP: Video DownloadHelper Companion App (vdhcoapp)
Date: Sun, 10 Oct 2021 06:53:07 +0000
Message-ID: <112046.c939418353@nixpkgs.nixlore.dev>
In-Reply-To: <112046@nixpkgs.nixlore.dev>
References: <112046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112046#issuecomment-939418353
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[global install](https://developer.mozilla.org/en-US/docs/Mozilla/Add-ons/WebExtensions/Native_manifests#linux) should work with
`/nix/store/*-vdhcoapp-*/lib/mozilla/native-messaging-hosts/net.downloadhelper.coapp.json`
and
`LD_LIBRARY_PATH+=:${vdhcoapp}/lib`
or
`MOZ_SYSTEM_DIR+=:${vdhcoapp}/lib`

but i always get

```
Companion App not installed
Checking companion app returned: No such native application net.downloadhelper.coapp
```

which is a known WONTFIX https://github.com/NixOS/nixpkgs/issues/47340#issuecomment-434052314
