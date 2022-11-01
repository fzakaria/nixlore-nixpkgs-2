From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mastodon default settings not sensibly usable, mastodon not a login user
Date: Tue, 01 Nov 2022 19:23:52 +0000
Message-ID: <199029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199029
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When one installs mastodon via the following minimal config:
```
{
  services.mastodon = {
    enable = true;
    localDomain = "mastodon.mydomain.org";
    configureNginx = true;
    smtp = {
      fromAddress = "admin@mydomain.org";
    };
  };
}
```
Then there is no obvious way to run tootctl. `root` or any other login user doesn't have the `mastodon-env` executable by default, nor can this be enabled in an obvious way. `mastodon` is not a login user, so can't (and shouldn't?) log in as `mastodon` and execute `mastodon-env tootctl`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install mastodon as per minimal config above
2. `mastodon-env tootctl foo`... nope.
3. `sudo -u mastodon mastodon-env tootctl foo`... nope.
4. `su - mastodon`... nope.
5. `login mastodon`... nope.

### Expected behavior

Any of:

* a setting `users.users.<myuser>.mastodonEnv` such that `mastodon-env` is installed for that user
* an explanation in the docs what to do
* `mastodon` as a login user (probably bad idea?)

Workaround: `su -s /bin/sh - mastodon`

CC @happy-river @erictapen

---
GitHub: https://github.com/NixOS/nixpkgs/issues/199029
