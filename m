From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dangerous race conditions and non-atomic procedures in luksroot.nix HMAC-SHA1 procedure leads to data loss
Date: Thu, 12 Jan 2023 08:55:01 +0000
Message-ID: <210329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210329
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

https://github.com/NixOS/nixpkgs/blob/e39c39072026604eaaa244fc8f28e44c1051e74c/nixos/modules/system/boot/luksroot.nix#L332-L344

Line 333 applies the `new_key` and permanently mutates the luks header on the disk, changing the luks passphrase **before** it stores the $new_salt to persistent `/crypt-storage`. This means that if there is a power outage on line 334, then the user will lose all access to their data, as the new key passphrase cannot be derived, since the salt was never stored on the persistent `/crypt-storage` in time.

We should store the old salt and the new salt in `/crypt-storage` **first**, and only then apply the `luksChangeKey` (`${cschange}` in the luksroot.nix code). This way **manual recovery** is always possible since the old salt and new salt are available. But no matter what we do, it seems like this code will always be destined to lose user data, I don't see a way of solving this race condition, as you always have to do one procedure before/after, and losing power at that critical moment will result in the inability to boot.

There was an unfinished attempt to make renewing the luks key passphrase with `luksChangeKey` optional, which would have prevented this issue if we were to default it to `false` https://github.com/NixOS/nixpkgs/pull/107038

Perhaps instead of using `luksChangeKey`, we could use `luksAddKey` and keep the old challenge available, only removing it when we're sure we've written the new salt. Though some may argue this can reduce security.

I think this code should be outright removed from Nixpkgs, as it is clearly buggy, unsafe, unatomic and can lead to easy data loss, with no clear safe solution. A friend of mine lost data like this, and it seems by looking at some of the commits to this file, others have as well?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210329
