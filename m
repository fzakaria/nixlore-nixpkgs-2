From: "bfcns" <bfcns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wrong data type for users.users.<name>.pamMount?
Date: Wed, 22 Mar 2023 21:20:56 +0000
Message-ID: <222611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222611
X-GitHub-Login: bfcns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug (Not a bug but a missing feature?)
I was able to mount a luks2 partition via users.users.name.pamMount

      users.users.lorem.pamMount =
          {
            user = "lorem";
            fstype = "crypt";
            cipher = "aes-xts-plain64";
            options = "no_read_workqueue,no_write_workqueue,allow_discard,fstype=ext4";
            path = "/dev/disk/by-uuid/<uuid>";
            mountpoint = "/mnt/<mountname>";
       };

but how will I be able to mount a second one with this?
Shouldn’t this be a list of set of attributes instead of single set of attributes?

What am I missing?

### Notify maintainers

@dnr @edolstra @rnhmjoj @pennae @volth @rickynils

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222611
