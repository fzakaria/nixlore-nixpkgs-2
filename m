From: "jzbor" <jzbor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud: Argument #2 ($key) cannot be empty in file...
Date: Tue, 05 Sep 2023 22:51:07 +0000
Message-ID: <253536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253536
X-GitHub-Login: jzbor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
This is another bug in Nextcloud I have hit on the server. I can't access the "Security" tab in the admin settings and I am not able to use my Nextcloud as an OAuth provider anymore.

The log looks something like this:
```json
{
    "reqId": "********************",
    "level": 3,
    "time": "2023-09-05T22:09:46+00:00",
    "remoteAddr": "*************************************",
    "user": "*****",
    "app": "index",
    "method": "GET",
    "url": "/settings/admin/security",
    "message": "{\"Exception\":\"Exception\",\"Message\":\"hash_hkdf(): Argument #2 ($key) cannot be empty in file /nix/store/7lihj0wc690gzd7nlvhazp5xqz981jbb-nextcloud-27.0.2/lib/private/Security/Crypto.php line 160\", <... A LOT more lines here, I am a little afraid to leak any sensitive information>}",
    "userAgent": "Mozilla/5.0 (X11; Linux x86_64; rv:109.0) Gecko/20100101 Firefox/116.0",
    "version": "27.0.2.1"
}
```
There is an upstream issue I think is related to this problem: [#34012](https://github.com/nextcloud/server/issues/34012). There is a [proposal for a patch](https://github.com/nextcloud/server/issues/34012#issuecomment-1471752423), but no verification or update on implementation of the patch in the upstream project.

I am not sure if there is anything that can be done in nixpkgs right now. If that is the case this is probably more of a tracking issue until upstream is fixed.

### Steps To Reproduce
I am not sure whether or how this is reproducible.

### Expected behavior
I should be able to access the "Security" settings in my Nextcloud.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/253536
