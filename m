From: "Ruin0x11" <Ruin0x11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: duplicity: Setting B2 credentials in `targetUrl` property without logging them to systemd
Date: Tue, 22 Jun 2021 22:45:39 +0000
Message-ID: <127844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127844
X-GitHub-Login: Ruin0x11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm rather new to nix, so please let me know if this isn't a valid issue.

I want to use `duplicity` to backup my server. It has a `targetUrl` property to specify the backend used. I use B2, and this is how they recommend building the URL:

```
b2://[keyID]:[application key]@[B2 bucket name]
```

I don't think these credentials can be specified in the environment like with the AWS backend; they have to be present in the URL itself. So I tried using shell expansion:

```nix
services.duplicity.targetUrl = "b2://$B2_KEYID:$B2_APPLICATION_KEY@$B2_BUCKET_NAME/backup";
services.duplicity.secretFile = "/etc/duplicity_secrets";
```

But this didn't work as I expected because the systemd script inside the `duplicity` package escapes the final shell command.

https://github.com/NixOS/nixpkgs/blob/465e5fc8cd73eca36e6bc4a320fdac8bd50bb160/nixos/modules/services/backup/duplicity.nix#L161-L166

I worked around this by grabbing the credentials from a `secret.nix` file and doing a string substitution.

```nix
services.duplicity.targetUrl = "b2://${secrets.duplicity.account}:${secrets.duplicity.key}@${secrets.duplicity.bucket}/backup";
```

However, this is less than ideal since the full command with the secrets present is logged to systemd's journal, because the generated script uses `set -x`. Is there at least some way to ensure this doesn't happen?

**To Reproduce**
As above.

**Expected behavior**
Using `duplicity` with the `b2://` backend without any secrets being logged.

**Notify maintainers**
@symphorien

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.43, NixOS, 21.05.1105.6613a30c5e3 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.05.1105.6613a30c5e3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127844
