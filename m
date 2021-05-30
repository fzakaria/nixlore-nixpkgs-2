From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cacerts: Make updater script aware of the nss_latest attribute
Date: Sun, 30 May 2021 14:57:18 +0000
Message-ID: <124969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124969
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

    Usually, on the stable channel, we have a nss_latest attribute that is
    more up to date than the nss attribute (which is usually frozen during
    branch-off and only receives security updates). Cacerts are a sensitive
    matter and should be updated more frequently than the stable NSS package,
    if required. By making the update script aware of the nss_latest
    attribute we can prefer that when it exists.

    By having this change in the unstable branch of Nixpgks we can carry it
    from release to release without requiring more churn from those doing
    the stable release maintenance.

###### Things done

- [x] executed the cacerts update script which resulted in a no-op and no error output.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124969
base-commit: 219d8381bdebfc37468953f8b5edfb2ddafa2961
