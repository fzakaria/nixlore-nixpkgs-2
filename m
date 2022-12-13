From: "uzytkownik" <uzytkownik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sssd_be crashes in 22.11
Date: Tue, 13 Dec 2022 00:08:20 +0000
Message-ID: <205859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205859
X-GitHub-Login: uzytkownik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
sssd_be crashes in 22.11 prohibiting users to log in

### Steps To Reproduce
1. Upgrade to 22.11
2. Try to log in

### Expected behavior
Users logs in

### Additional context
```
#0  0x00007f53556cabc7 __pthread_kill_implementation (libc.so.6 + 0x8abc7)
#1  0x00007f535657db46 raise (libc.so.6 + 0x3db46)
#2  0x00007f53565684b5 abort (libc.so.6 + 0x284b5)
#3  0x00007f5354d6ca3c __talloc_with_prefix.cold (libtalloc-samba4.so + 0x2a3c)
#4  0x00007f5354d70127 _talloc_zero (libtalloc-samba4.so + 0x6127)
#5  0x00007f53550b1ea0 ndr_pull_init_blob (libndr.so.3 + 0xdea0)
#6  0x00007f53554edbdf netlogon_get_domain_info (libsss_ad.so + 0x29bdf)
#7  0x00007f53554f0baf ad_cldap_ping_dc_done (libsss_ad.so + 0x2cbaf)
#8  0x00007f5354fa9583 generic_ext_search_handler.constprop.0 (libsss_ldap_common.so + 0x2c583)
#9  0x00007f5354fac10f sdap_get_generic_op_finished (libsss_ldap_common.so + 0x2f10f)
#10 0x00007f5354faa07d sdap_process_result (libsss_ldap_common + 0x2d07d)
#11 0x00007f5356968319 tevent_common_invoke_timer_handle (libtevent.so.0 + 0xc319)
#12 0x00007f53569684bc tevent_common_loop_timer_delay (libtevent.so.0 + 0xc4bc)
#13 0x00007f5356969588 epool_event_loop_once (libtevent.so.0 + 0xd588)
#14 0x00007f5356967947 std_event_loop_once (libtevent.so.0 + 0xb947)
#15 0x00007f5356962ae4 _tevent_loop_once (libtevent.so.0 + 0x6ae4)
#16 0x00007f5356962dcb tevent_common_loop_wait (libtevent.so.0 + 0x6dcb)
#17 0x00007f53569678e7 std_event_loop_wait (libtevent.so.0 + 0xb8e7)
#18 0x00007f53570f5463 server_loop (libsss_utils.so + 0x4e463)
#19 0x000000000040a052 main(sssd_be + 0xa052)
#20 0x00007f535656924e __libc_start_call_main (libc.so.6 + 0x2924e)
#21 0x00007f5356569309 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x29309)
#22 0x000000000040a215 _start (sssd_be + 0xa215)
```

### Notify maintainers
@outergod @illustris 

### Metadata
Since I needed the system to be usable I already downgraded.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/205859
