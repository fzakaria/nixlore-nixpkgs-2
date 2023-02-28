From: "colin-arnott-xero" <colin-arnott-xero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mailutils
Date: Tue, 28 Feb 2023 21:58:45 +0000
Message-ID: <218893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218893
X-GitHub-Login: colin-arnott-xero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `mailutils`

### Build log

```
## ------------------------------ ##
## GNU Mailutils 3.15 test suite. ##
## ------------------------------ ##
  1: Constants                                       FAILED (const.at:17)

mu-address functions

  2: mu-address-get-count                            FAILED (address-count.at:8)
  3: mu-address-get-domain                           FAILED (address-domain.at:8)
  4: mu-address-get-domain with arg                  FAILED (address-domain.at:15)
  5: mu-address-get-local                            FAILED (address-local.at:8)
  6: mu-address-get-local with arg                   FAILED (address-local.at:15)
  7: mu-address-get-email                            FAILED (address-email.at:8)
  8: mu-address-get-personal                         FAILED (address-personal.at:8)

mu-message functions

  9: message print                                   FAILED (message-print.at:9)
 10: mu-message-get-size                             FAILED (message-get-size.at:9)
 11: mu-message-get-lines                            FAILED (message-get-lines.at:9)
 12: message-get-envelope                            FAILED (message-get-envelope.at:8)
 13: message-get-sender                              FAILED (message-get-sender.at:8)
 14: message-get-envelope-date                       FAILED (message-get-envelope-date.at:8)
 15: message-get-header                              FAILED (message-get-header.at:8)
 16: mu-message-get-header-fields                    FAILED (message-get-header-fields.at:8)
 17: message port (body)                             FAILED (message-port-read-1.at:9)
 18: message port (all)                              FAILED (message-port-read-2.at:9)
 19: mu-message-multipart?                           FAILED (message-multipart.at:9)
 20: mu-message-get-num-parts                        FAILED (message-get-num-parts.at:9)
 21: mu-message-get-part                             FAILED (message-get-part.at:9)
 22: message-set-header                              FAILED (message-set-header.at:8)
 23: message-set-header-fields                       FAILED (message-set-header-fields.at:8)
 24: mu-message-create                               FAILED (message-create.at:9)
 25: message port (body)                             FAILED (message-port-1.at:9)
 26: message port (full)                             FAILED (message-port-2.at:9)
 27: message body                                    FAILED (message-body.at:9)
 28: mu-body?                                        FAILED (bodyp.at:9)
 29: mu-message-delete                               FAILED (message-delete.at:9)

mu-mailbox functions

 30: mu-mailbox-open                                 FAILED (mailbox-open.at:9)
 31: mu-mailbox-open exception                       FAILED (mailbox-open-exc.at:9)
 32: mailbox print                                   FAILED (mailbox-print.at:9)
 33: mu-mailbox-get-url                              FAILED (mailbox-get-url.at:9)
 34: mu-mailbox-get-size                             FAILED (mailbox-get-size.at:9)
 35: mu-mailbox-messages-count                       FAILED (mailbox-messages-count.at:9)
 36: mu-mailbox-get-message                          FAILED (mailbox-get-message.at:9)
 37: mu-mailbox-first/next-message                   FAILED (mailbox-iterate.at:9)
 38: mu-mailbox-append-message                       FAILED (mailbox-append-message.at:19)
 39: mailbox-expunge                                 FAILED (mailbox-expunge.at:9)
 40: mu-message-set/get-flag                         FAILED (message-get-flag.at:9)

mu-mime functions

 41: mu-mime-create (from file)                      FAILED (mime-create.at:9)
 42: mu-mime?                                        FAILED (mime-p.at:9)
 43: mu-mime-multipart?                              FAILED (mime-multipart-p.at:9)
 44: mu-mime-get-num-parts                           FAILED (mime-get-num-parts.at:9)
 45: mu-mime-get-part                                FAILED (mime-get-part.at:9)
 46: mu-mime-add-part and mu-mime-get-message        FAILED (mime-add-part.at:9)
```

### Additional context

https://gist.github.com/colin-arnott-xero/6057c23376abf86c44be974815cb18e8

### Notify maintainers

@orivej @vrthra

### Metadata

```console
[nobody@localhost:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.3.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.2`
 - channels(colin.arnott): `"darwin"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/yf26s7734ql7q05zlq6nq4y5q3rjyhj7-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218893
