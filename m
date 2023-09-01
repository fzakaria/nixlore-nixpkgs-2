From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/dovecot: provide quota-status service over unix sockets
Date: Fri, 01 Sep 2023 15:30:54 +0000
Message-ID: <252801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252801
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the feature request
The `services.dovecot2` configs allow easy quota-status configuration, but only for a internet socket. Unix sockets are [also supported](https://dovecot.org/list/dovecot/2017-June/108357.html) and preferred by me for localhost communication.

In my dovecot + postfix mail server setup, postfix checks on incoming mails the quota of the recepient's mailbox by asking dovecot. For [_reasons_](https://blog.mynacol.xyz/en/mail-server-at-home/) I use a different network namespace for postfix, making inet-based communication between the two impossible.

### Expected behavior
Provide relevant options to create the quota-status service as a unix socket. Maybe draw inspiration from `services.redis.servers.<name>.unixSocket` et al.

### Current solution
I solved this by recreating the relevant part of the config. Not to be taken as-is.
```nix
services.dovecot2 = {
  enableQuota = false;
  extraConfig = ''
    service quota-status {
      executable = ${dovecotPkg}/libexec/dovecot/quota-status -p postfix
      unix_listener quota-status {
        user = postfix
        group = postfix
        mode = 0600
      }
      inet_listener {
        port = ${cfg.quotaPort}
      }
      client_limit = 1
    }

    plugin {
      quota_rule = *:storage=${cfg.quotaGlobalPerUser}
      quota = count:User quota # per virtual mail user quota
      quota_status_success = DUNNO
      quota_status_nouser = DUNNO
      quota_status_overquota = "552 5.2.2 Mailbox is full"
      quota_grace = 10%%
      quota_vsizes = yes
    }
  '';
};
```
### Additional idea
During the implementation of my workaround I questioned why there is no generic attribute set from which the config file is generated (similar to `services.postfix.config`). That would avoid having to copy-paste large parts of the config for some small modifications.

### Notify maintainers
@ajs124 @globin @fpletz

(I added some relevant labels, feel free to change them)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/252801
