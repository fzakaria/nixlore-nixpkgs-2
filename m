From: "jumper149" <jumper149@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Taskserver: clearly separate manual server and client options
Date: Sun, 23 May 2021 12:04:15 +0000
Message-ID: <124146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124146
X-GitHub-Login: jumper149
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently when setting one of the following options, all automatic certificate generation will be stopped!

- services.taskserver.manual.server.cert
- services.taskserver.manual.server.crl
- services.taskserver.manual.server.key
- services.taskserver.manual.ca.cert

Semantically one should differentiate between server and client options in this case.

| server | client |
| --- | --- |
| server.cert | ca.cert |
| server.crl | |
| server.key

The `ca.cert`, client-certificate and client-key could still be generated automatically when one of the server options is set.
That way `nixos-taskserver user export orgname username` could still export the correct information.

In general the whole conept of what each option does is kind of poorly documented.
The best help was this source: http://www.mrwonko.de/blog/2017/using-letsencrypt-certificates-with-a-taskwarrior-server.html

### What should be done?
- Improve documentation on what each option actually does (maybe improve documentation on taskserver's side too)
- Maybe split up automatic generation of certificates into semantic categories

---
GitHub: https://github.com/NixOS/nixpkgs/issues/124146
