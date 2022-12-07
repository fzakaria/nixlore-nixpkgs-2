From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sssd with AD stopped working after upgrading to 22.11
Date: Wed, 07 Dec 2022 14:03:00 +0000
Message-ID: <204993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204993
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The setup did work in 22.05. In 22.11, it does not work online. Offline login with cached credentials works fine, once sssd can reach the AD and tries to get online the sssd service fails. This behavior is also present when overriding the sssd package in 22.11 to version `2.7.0` (the version that worked in 22.05).

I did not spot anything suspicious in the logs, here is the part previous and shortly after to the failure:

logs
```

Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Found 4 domain controllers in domain FFM._sites.<MY_ADs_FQDN>
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Batch 1: dc04.<MY_ADs_FQDN>:389
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Batch 1: dc01.<MY_ADs_FQDN>:389
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Batch 1: dc03.<MY_ADs_FQDN>:389
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Batch 1: dc02.<MY_ADs_FQDN>:389
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Resolving host dc04.<MY_ADs_FQDN>
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: [dc04.<MY_ADs_FQDN>] does not look like an IP address
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Querying files
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Trying to resolve A record of 'dc04.<MY_ADs_FQDN>' in files
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Resolving host dc01.<MY_ADs_FQDN>
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: [dc01.<MY_ADs_FQDN>] does not look like an IP address
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Querying files
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Trying to resolve A record of 'dc01.<MY_ADs_FQDN>' in files
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Resolving host dc03.<MY_ADs_FQDN>
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: [dc03.<MY_ADs_FQDN>] does not look like an IP address
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Querying files
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Trying to resolve A record of 'dc03.<MY_ADs_FQDN>' in files
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Resolving host dc02.<MY_ADs_FQDN>
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: [dc02.<MY_ADs_FQDN>] does not look like an IP address
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Querying files
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Trying to resolve A record of 'dc02.<MY_ADs_FQDN>' in files
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Querying files
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Trying to resolve AAAA record of 'dc04.<MY_ADs_FQDN>' in files
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Querying files
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Trying to resolve AAAA record of 'dc01.<MY_ADs_FQDN>' in files
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Querying files
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Trying to resolve AAAA record of 'dc03.<MY_ADs_FQDN>' in files
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Querying files
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Trying to resolve AAAA record of 'dc02.<MY_ADs_FQDN>' in files
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: No more address families to retry
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Querying DNS
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: No more address families to retry
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Querying DNS
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: No more address families to retry
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Querying DNS
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: No more address families to retry
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Querying DNS
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Trying to resolve A record of 'dc04.<MY_ADs_FQDN>' in DNS
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Scheduling a timeout of 3 seconds
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Scheduling DNS timeout watcher
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Trying to resolve A record of 'dc01.<MY_ADs_FQDN>' in DNS
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Scheduling a timeout of 3 seconds
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Scheduling DNS timeout watcher
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Trying to resolve A record of 'dc03.<MY_ADs_FQDN>' in DNS
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Scheduling a timeout of 3 seconds
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Scheduling DNS timeout watcher
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Trying to resolve A record of 'dc02.<MY_ADs_FQDN>' in DNS
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Scheduling a timeout of 3 seconds
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Scheduling DNS timeout watcher
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Parsing an A reply
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Deleting request watch
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Connecting to ldap://dc04.<MY_ADs_FQDN>:389
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Using file descriptor [23] for the connection.
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Setting 6 seconds timeout [ldap_network_timeout] for connecting
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Parsing an A reply
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Deleting request watch
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Connecting to ldap://dc01.<MY_ADs_FQDN>:389
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Using file descriptor [24] for the connection.
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Setting 6 seconds timeout [ldap_network_timeout] for connecting
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Parsing an A reply
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Deleting request watch
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Connecting to ldap://dc03.<MY_ADs_FQDN>:389
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Using file descriptor [25] for the connection.
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Setting 6 seconds timeout [ldap_network_timeout] for connecting
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Unscheduling DNS timeout watcher
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Parsing an A reply
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Deleting request watch
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Connecting to ldap://dc02.<MY_ADs_FQDN>:389
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Using file descriptor [26] for the connection.
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Setting 6 seconds timeout [ldap_network_timeout] for connecting
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: New connection to [ldap://dc03.<MY_ADs_FQDN>:389/??base] with fd [25]
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Successful connection to ldap://dc03.<MY_ADs_FQDN>:389
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Searching 10.184.193.3:389
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: calling ldap_search_ext with [(&(DnsDomain=<MY_ADs_FQDN>)(NtVer=\14\00\00\00))][].
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Requesting attrs: [netlogon]
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: ldap_search_ext called, msgid = 1
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: New operation 1 timeout 1
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: New connection to [ldap://dc04.<MY_ADs_FQDN>:389/??base] with fd [23]
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Successful connection to ldap://dc04.<MY_ADs_FQDN>:389
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Searching 10.184.193.4:389
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: calling ldap_search_ext with [(&(DnsDomain=<MY_ADs_FQDN>)(NtVer=\14\00\00\00))][].
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Requesting attrs: [netlogon]
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: ldap_search_ext called, msgid = 1
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: New operation 1 timeout 1
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: New connection to [ldap://dc01.<MY_ADs_FQDN>:389/??base] with fd [24]
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Successful connection to ldap://dc01.<MY_ADs_FQDN>:389
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Searching 10.184.193.1:389
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: calling ldap_search_ext with [(&(DnsDomain=<MY_ADs_FQDN>)(NtVer=\14\00\00\00))][].
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Requesting attrs: [netlogon]
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: ldap_search_ext called, msgid = 1
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: New operation 1 timeout 1
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: New connection to [ldap://dc02.<MY_ADs_FQDN>:389/??base] with fd [26]
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Successful connection to ldap://dc02.<MY_ADs_FQDN>:389
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Searching 10.184.193.2:389
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: calling ldap_search_ext with [(&(DnsDomain=<MY_ADs_FQDN>)(NtVer=\14\00\00\00))][].
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: Requesting attrs: [netlogon]
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: ldap_search_ext called, msgid = 1
Dez 07 14:42:33 <MY_HOSTNAME> sssd_be[8731]: New operation 1 timeout 1
Dez 07 14:42:34 <MY_HOSTNAME> sssd_be[8731]: Trace: sh[0x2001210], connected[1], ops[0x202acf0], ldap[0x2007440]
Dez 07 14:42:34 <MY_HOSTNAME> sssd_be[8731]: Message type: [LDAP_RES_SEARCH_ENTRY]
Dez 07 14:42:34 <MY_HOSTNAME> sssd_be[8731]: Handling LDAP operation [1][server: [10.184.193.3:389] filter: [(&(DnsDomain=<MY_ADs_FQDN>)(NtVer=\14\00\00\00))] base: []] took [21.106] milliseconds.
Dez 07 14:42:34 <MY_HOSTNAME> sssd_be[8731]: OriginalDN: [].
Dez 07 14:42:34 <MY_HOSTNAME> sssd_be[8731]: No sub-attributes for [netlogon]
Dez 07 14:42:34 <MY_HOSTNAME> sssd_be[8731]: Trace: sh[0x2001210], connected[1], ops[0x202acf0], ldap[0x2007440]
Dez 07 14:42:34 <MY_HOSTNAME> sssd_be[8731]: Message type: [LDAP_RES_SEARCH_RESULT]
Dez 07 14:42:34 <MY_HOSTNAME> sssd_be[8731]: Search result: Success(0), no errmsg set
Dez 07 14:42:34 <MY_HOSTNAME> sssd_be[8731]: Operation 1 finished
Dez 07 14:42:34 <MY_HOSTNAME> sssd_be[8731]: Trace: sh[0x2001210], connected[1], ops[(nil)], ldap[0x2007440], destructor_lock[0], release_memory[0]
Dez 07 14:42:34 <MY_HOSTNAME> sssd_be[8731]: Successfully removed connection callback.
Dez 07 14:42:34 <MY_HOSTNAME> sssd_pam[8675]: Connection lost. Terminating active requests.
Dez 07 14:42:34 <MY_HOSTNAME> sssd[8671]: Connection lost. Terminating active requests.
Dez 07 14:42:34 <MY_HOSTNAME> sssd_nss[8674]: Connection lost. Terminating active requests.
Dez 07 14:42:34 <MY_HOSTNAME> sssd[8671]: Remote client terminated the connection. Releasing data...
Dez 07 14:42:34 <MY_HOSTNAME> sssd[8671]: Connection 0x12ee1a0 will be freed during next loop!
Dez 07 14:42:34 <MY_HOSTNAME> sssd[8671]: SIGCHLD handler of service <MY_ADs_FQDN> called
Dez 07 14:42:34 <MY_HOSTNAME> sssd[8671]: Child [8731] ('<MY_ADs_FQDN>':'%BE_<MY_ADs_FQDN>') terminated with signal [6]
Dez 07 14:42:34 <MY_HOSTNAME> sssd[8671]: Process [<MY_ADs_FQDN>], definitely stopped!
Dez 07 14:42:34 <MY_HOSTNAME> sssd[8671]: Exiting the SSSD. Could not restart critical service [<MY_ADs_FQDN>].
Dez 07 14:42:34 <MY_HOSTNAME> sssd[8671]: Returned with: 1
Dez 07 14:42:34 <MY_HOSTNAME> sssd[8671]: Terminating [pac][8676]
Dez 07 14:42:34 <MY_HOSTNAME> sssd[8671]: Child [pac] exited gracefully
Dez 07 14:42:34 <MY_HOSTNAME> sssd[8671]: Terminating [pam][8675]
Dez 07 14:42:34 <MY_HOSTNAME> sssd_pam[8675]: Responder is being shut down
Dez 07 14:42:34 <MY_HOSTNAME> sssd_pam[8675]: SIGTERM: killing children
Dez 07 14:42:34 <MY_HOSTNAME> sssd_pam[8675]: Shutting down (status = 0)
Dez 07 14:42:34 <MY_HOSTNAME> sssd_pam[8675]: Shutting down (status = 0)
Dez 07 14:42:34 <MY_HOSTNAME> sssd[8671]: Child [pam] exited gracefully
Dez 07 14:42:34 <MY_HOSTNAME> sssd[8671]: Terminating [nss][8674]
Dez 07 14:42:34 <MY_HOSTNAME> sssd_nss[8674]: Responder is being shut down
Dez 07 14:42:34 <MY_HOSTNAME> sssd_nss[8674]: Terminated client [0x857650][11]
Dez 07 14:42:34 <MY_HOSTNAME> sssd_nss[8674]: SIGTERM: killing children
Dez 07 14:42:34 <MY_HOSTNAME> sssd_nss[8674]: Shutting down (status = 0)
Dez 07 14:42:34 <MY_HOSTNAME> sssd_nss[8674]: Shutting down (status = 0)
Dez 07 14:42:34 <MY_HOSTNAME> sssd[8671]: Child [nss] exited gracefully
Dez 07 14:42:34 <MY_HOSTNAME> sssd[8671]: Closing inotify fd 4
Dez 07 14:42:34 <MY_HOSTNAME> systemd[1]: sssd.service: Main process exited, code=exited, status=1/FAILURE
Dez 07 14:42:34 <MY_HOSTNAME> systemd[1]: sssd.service: Failed with result 'exit-code'.
Dez 07 14:42:34 <MY_HOSTNAME> systemd[1]: sssd.service: Consumed 325ms CPU time, received 7.0K IP traffic, sent 7.1K IP traffic.
```
### Steps To Reproduce

To me it is unclear what exactly is needed to reproduce this.

### Expected behavior

SSSD works with the AD, and does not die when trying to reach the DC

### Notify maintainers

@bbigras

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.11, NixOS, 22.11 (Raccoon)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `""`
 - channels(zaes_wa): `"nixpkgs-21.11.334247.573095944e7"`
 - nixpkgs: `/home/zaes_wa/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/204993
