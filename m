From: "jzbor" <jzbor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud: Empty Files on chunked uploads
Date: Sat, 02 Sep 2023 17:27:48 +0000
Message-ID: <252980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252980
X-GitHub-Login: jzbor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I own an Android Tablet with Nextcloud Sync supposedly supported by the OEM. However files that are uploaded are empty (0 bytes in size). It seems to be an issue with Nextcloud, as described in the issue below.

One user suggests enabling `fastcgi_request_buffering`.  I am not sure if this causes any unknown regressions, but I have not been able to configure Nextcloud to test it. My suggestion is to either expose the option via the module for users to change or evaluate changing it in nixpkgs.

Upstream issue: [#7995](https://github.com/nextcloud/server/issues/7995)

### Steps To Reproduce
Although I have not tested it with curl myself [other Nextcloud users](https://github.com/nextcloud/server/issues/7995#issuecomment-359851747) seem to have been able to reproduce the issue with this command:
```sh
curl -v -X PUT --header "Transfer-Encoding: chunked" -d @testfile.bin "http://ubuntu.local/remote.php/webdav/testfile.bin" -u admin:admin
```

### Expected behavior
Nextcloud should work with chunked uploads.

### Notify maintainers
@schneefux @bachp @globin @Ma27 


### Metadata
```
- system: `"aarch64-linux"`
 - host os: `Linux 6.1.47, NixOS, 23.11 (Tapir), 23.11.20230822.a2eca34`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/etc/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/252980
